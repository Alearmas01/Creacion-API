use master
go


create database Prg4_Parc1_Armas30990
go

use Prg4_Parc1_Armas30990
go

create table Deposito (
Id int  primary key identity,
Nombre nvarchar(100) not null
)
go


insert into Deposito values('Herramientas')
insert into Deposito values('Perfumeria')
go


create procedure SP_Deposito_GetAll
as
begin 

Select * from Deposito

end
go

create procedure SP_Deposito_GetId
@Id int

as
begin 

Select * from Deposito
where Id = @Id

end
go


create procedure SP_Deposito_I
@Nombre nvarchar(100)
as
begin 

insert into Deposito values(@Nombre)

end
go


create procedure SP_Deposito_D
@Id int
as
begin 

delete Deposito Where Id = @Id

end
go

create procedure SP_Deposito_U
@Id int,
@Nombre nvarchar(100)
as
begin 

Update Deposito 
set Nombre = @Nombre
where Id = @Id

end
go
