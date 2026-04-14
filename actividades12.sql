use empresa_dam;
/*DELIMITER //
CREATE PROCEDURE MostrarDescri (codar char(5))
BEGIN
DECLARE encontrado boolean DEFAULT 1;
DECLARE descri varchar(30);
DECLARE CONTINUE HANDLER FOR NOT FOUND SET encontrado = 0;
SELECT DesArt INTO descri FROM Articulo WHERE codart = codar;
IF encontrado = 0 THEN
	SELECT CONCAT ('No existe ningún artículo con el código ', codar) Aviso;
else
	SELECT CONCAT ('La descripción del artículo con código ', codar,' es ',descri) Mensaje;
END IF;
END//
*/

/*1. Crea un procedimiento que reciba un número de departamento y muestre su nombre y localidad.
Si no existe ningún departamento con el número pasado como parámetro, se generará un mensaje
de error que informe de tal circunstancia.*/

delimiter //
create procedure mostrarDep(numerodep int)
begin
declare encontrado boolean default 1;
declare nombreDepa varchar(40);
declare localidadDep varchar(40);
declare continue handler for not found set encontrado = 0;
select NomDep, Localidad into nombreDepa, localidadDep
from departamento 
where NumDep = numerodep;

if encontrado = 0 then
	select concat('No existe departamento con el codigo ', numerodep) AvisoNoExiste;
else 
	select concat('El nombre del departamento de numero ', numerodep, ' es ', nombreDepa, ' y esta en la localidad ', localidadDep) AvisoSiExiste;
end if;
end //

call mostrarDep(8);


/*2. Crea un procedimiento que reciba un número de departamento, nombre y localidad. Este
procedimiento se ha de encargar de añadir un nuevo departamento a la tabla Departamento con
los datos recibidos como parámetros. En caso de que ya exista un departamento con el número
recibido como parámetro, se deberá mostrar un mensaje de error significativo.*/

delimiter //
create procedure insertarDep (numeroDep int, nombreDep varchar(40), localidadDep varchar(40))
begin
declare hayDepa boolean default 1;
declare continue handler for not found set hayDepa = 0;
select *
from departamento
where NumDep = numeroDep; 

if hayDepa = 0 then
	insert into departamento
    set NumDep = numeroDep, 
		NomDep = nombreDep, 
        Localidad = localidadDep;
else
	select concat('Ya existe un departamento con numero ', numeroDep);
end if;
end//

call insertarDep(15, 'Delivery', 'Madrid');

select *
from departamento
where NumDep = 15; 

select count(NumDep)
from departamento;

/*3. Crea un procedimiento que reciba el número de un departamento y un nombre de departamento.
El objetivo es asignar al departamento con el número recibido como primer parámetro el nuevo
nombre recibido como segundo parámetro. El procedimiento deberá encargarse de realizar tal
modificación, informando de si se ha podido llevar a cabo. Hay dos motivos por los cuales puede
no ser posible llevarla a cabo: 1) porque no exista ningún departamento con el número recibido
como parámetro, 2) porque no se le puede asignar el nuevo nombre debido a que ya hay otro
departamento con ese mismo nombre (ten en cuenta que el nombre de los departamentos es único).
Si se produce cualquiera de estas dos situaciones, se deberá mostrar un mensaje de error
significativo.*/

delimiter //
create procedure credDepartamento (numeroDep int, nombreDep varchar(40))
begin 
declare existeDep boolean default 0;
declare continue handler for 1062 set existeDep=1;
insert into departamento3 values (numeroDep, nombreDep, 'Bilbao');
if existeDep = 1 then
	select concat('Ya existe un departamento con numero ', numeroDep, ' o el nombre ', nombreDep, ' ya está en uso') Error;
end if;
end//


call credDepartamento(7, 'Prueba4');



/*4. Crea un procedimiento que reciba el número de un departamento y se encargue de eliminarlo. En
tal caso, se mostrará un mensaje que informe de la eliminación. No obstante, puede ocurrir que
no sea posible eliminar el departamento por dos motivos: 1) porque no exista ningún departamento
con el número pasado como parámetro, 2) porque no sea posible eliminarlo si hay algún empleado
trabajando en él. En cualquiera de estos dos casos, se deberá mostrar un mensaje de error
significativo.*/
delimiter //
create procedure eliminarDep(numeroDep int)
begin 
declare existeDep boolean default  1;
declare continue handler for not found set existeDep=0;
delete from departamento3 
	where numdep = numeroDep;
if existeDep=0 then
	select concat('No existe un departamento con numero ', numeroDep) Error;
end if;
end//

call eliminarDep(12);

/*5. Crea un procedimiento que añada nuevas localidades a la base de datos. Este procedimiento
recibirá cuatro parámetros: el identificativo de la localidad, su nombre, su población y el número
de la provincia a la que pertenece. El procedimiento intentará añadir dicha localidad a la base de
datos. Sin embargo se pueden dar dos posibles situaciones de error: 1) que ya haya una localidad
con el número pasado como parámetro, en cuyo caso se mostrará el mensaje “Ya hay una localidad
con el número XXXX”; 2) que el número de la provincia que se pasa al procedimiento sea erróneo,
en cuyo caso se mostrará el mensaje “No hay ninguna provincia con el número XX”. Si se puede
añadir la localidad a la base de datos, se mostrará el mensaje: “Se ha añadido una localidad con el
número XXXX llamada YYYYYYYY”.*/


/*Lleva a cabo las siguientes operaciones sobre las bases de datos Empresa:
6. Codifica un procedimiento que reciba como parámetros dos números: un salario mínimo y un
salario máximo. Se debe mostrar por cada empleado de la tabla Empleado que cobre un salario
entre los dos pasados como parámetro (ambos incluidos), su nombre, salario, comisión, porcentaje
que supone la comisión con respecto al salario (redondeado a dos decimales) y el nombre del
departamento en el que trabaja.*/


/*7. Crea un procedimiento que muestre para los dos departamentos con más empleados, su nombre,
número de empleados y salario medio de estos (redondeado a dos decimales).*/


/*8. Crea un procedimiento que muestre los siguientes datos de empleados: nombre, puesto, salario y
comisión. Solamente se deberán mostrar los datos de los empleados con menor salario. Además,
se deberán mostrar solo los datos de tantos empleados como indique el número recibido como
parámetro.*/