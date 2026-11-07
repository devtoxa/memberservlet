package com.member.model;

import java.util.ArrayList;

public interface MemberDAO {
	public void register(Member member);
	public void memberUpdate(Member member);
	public int memberUpdate(String userid);
	public void memberDelete(String userid);
	public ArrayList<Member> getMemberList();
	public int getCount();
	public String memberIdCheck(String userid);
	public Member memberLoginCheck(String userid, String pwd);
}
