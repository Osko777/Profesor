package org.action.profesor;

import org.dao.profesor.DaoProfesor;
import org.modelo.profesor.Profesor;

import com.opensymphony.xwork2.ActionSupport;
import com.opensymphony.xwork2.ModelDriven;

@SuppressWarnings("serial")
public class ActionProfesor extends ActionSupport implements ModelDriven<Profesor> {
	
	private Profesor profesor = new Profesor();
	private DaoProfesor dao = new DaoProfesor();
	
	public String execute() {
		return SUCCESS;
	}
	
	public String add() {
		dao.addProfesor(profesor);
		return SUCCESS;
	}

	@Override
	public Profesor getModel() {
		// TODO Auto-generated method stub
		return profesor;
	}
	
	

}
