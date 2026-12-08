-- Select UniversityName, TeamName
-- from Team as T
-- join Conference as C on T.ConferenceId = C.ConferenceId
-- where ConferenceName = 'Big 12'

-- Store Procedure
-- SQL + Transact-SQL

 go
  
 Create or Alter Procedure procGetAllTeamsInConference
 (
     @ConferenceName nvarchar(50)
 
 )
 as
 begin
 
     select UniversityName, TeamName
     from Team as T
     inner join Conference as C on T.ConferenceId = C.ConferenceId
     where ConferenceName = @ConferenceName;
end;
 
--execute - procGetAllTeamsInConference @ConferenceName ='Big 12'
 
 go
 
--Optionality for user input
Create or Alter Procedure procGetAllTeamsByConference
(
    @ConferenceName nvarchar(50)
    
)
as
begin

    select UniversityName, TeamName
    from Team as T
    inner join Conference as C on T.ConferenceId = C.ConferenceId
    --where ConferenceName is NULL or ConferenceName = @ConferenceName;
    where ConferenceName = isNULL(@ConferenceName, ConferenceName);
end;

go

--AddGame(HomeTeamId int, AwayTeamId int, GameDate, gameStartTime, StadiumId)

Create or alter procedure ProcScheduleGame
(
    @HomeTeamId int,
    @AwayTeamId int,
    @GameDate date,
    @gameStartTime time,
    @StadiumId int,
    @GameId int output, @message nvarchar(1000) output
)
as
begin

    begin try
        insert into Game (HomeTeamId, AwayTeamId, GameDate, gameTime, StadiumId)
        values (@HomeTeamId, @AwayTeamId, @GameDate, @gameStartTime, @StadiumId);

        set @GameId = scope_identity();
        set @message = 'Game scheduled successfully.';
    end try

    begin catch
        if error_message() like '%UQ[_]Game%'
        begin
            set @message = 'Game already schedule for this time';
            set @GameId = -1;
        end
    end catch

end;

/*
declare @GameId int, @message nvarchar(1000);
-- Execute ProcGetAllTeamsByConference @ConferenceName  = 'Big 12';
-- Execute ProcGetAllTeamsByConference;
print @GameId;
print @message;
*/

go

--Update Game Scores

create or alter procedure ProcUpdateGameScores
(
    @GameId int, @HomeTeamScore int, @AwayTeamScore int
)
as

begin

    update Game
    set HomeScore = @HomeTeamScore, AwayScore = @AwayTeamScore
    where GameId = @GameId;

end;

/*
execute procUpdateGameScores @GameId = 1, @HomeTeamScore = 28, @AwayTeamScore = 14;
select * from Game order by @gameId desc;
*/

--Delete

go

create or alter procedure ProcRemoveFavoriteTeam
(
    @AppUserId int, @TeamId int
)
as

begin

    delete from AppUserTeam
    where UserId = @AppUserId and TeamId = @TeamId;

end;