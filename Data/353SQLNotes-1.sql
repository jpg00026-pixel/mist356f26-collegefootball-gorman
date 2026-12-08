


--AddGame(HomeTeamId int, AwayTeamId int, GameDate, gameStartTime, StadiumId)

Create or alter procedure ProcScheduleGame
(
    @HomeTeamId int,
    @AwayTeamId int,
    @GameDate date,
    @gameStartTime time,
    @StadiumId int,
    @GameId int output
)
as
begin

    insert into Game (HomeTeamId, AwayTeamId, GameDate, gameTime, StadiumId)
    values (@HomeTeamId, @AwayTeamId, @GameDate, @gameStartTime, @StadiumId);

set @GameId = scope_identity();


end;


-- Create / Insert / Add
-- Read / Select 
-- Update / Edit / Alter
-- Delete

-- execute procScheduleGame @HomeTeamId = 1, @AwayTeamId = 2, @GameId = 3 output, GameDate = '2026-11-14', @gameStartTime = '19:00:00', @StadiumId = 1

--print @GameId