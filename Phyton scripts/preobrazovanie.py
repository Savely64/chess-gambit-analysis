import zstandard as zstd
import io
import os
import chess.pgn
import pandas as pd
from scipy.stats import zscore

spisokpartyy = []
with open('../data/RAW/lichess_db_standard_rated_2013-12.pgn.zst', 'rb') as file:
    dctx = zstd.ZstdDecompressor()
    with dctx.stream_reader(file) as reader:
        text_stream = io.TextIOWrapper(reader, encoding='utf-8')

        for i in range(3000):
            game = chess.pgn.read_game(text_stream)
            moves = list(game.mainline_moves())

            if len(moves) < 3:
                continue

            debut = f'1.{moves[0]} 2.{moves[1]} 3.{moves[2]}'

            headers = dict(game.headers)
            headers['Debut'] = debut

            spisokpartyy.append(headers)


df = pd.DataFrame(spisokpartyy)
df = df[['Site','Result', 'WhiteElo','BlackElo', 'WhiteRatingDiff', 'BlackRatingDiff', 'ECO', 'Opening', 'TimeControl', 'UTCTime', 'Debut']]
cols = ['WhiteElo', 'BlackElo','WhiteRatingDiff', 'BlackRatingDiff']

df[['WhiteElo', 'BlackElo','WhiteRatingDiff', 'BlackRatingDiff']] = df[['WhiteElo', 'BlackElo','WhiteRatingDiff', 'BlackRatingDiff']].astype(float)

df['Whitezscore'] = zscore(df['WhiteRatingDiff'])
df['Blackzscore'] = zscore(df['BlackRatingDiff'])
df =df[(df['Whitezscore'].abs() <= 2) & (df['Blackzscore'].abs() <= 2)]
cols = ['WhiteRatingDiff', 'BlackRatingDiff']

df['WhiteScore'] = df['Result'].map({'1-0': 1, '0-1': 0, '1/2-1/2': 0.5})


print(df[cols].mean())

df.to_csv(r'../data/Ready/ready_forcreate.csv', index = False)