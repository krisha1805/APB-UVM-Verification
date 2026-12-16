// Code your desi
module apb_assertions(apb_if vif);
/*  
always @(posedge vif.PCLK) begin
    if (vif.PSLVERR)
        $display("PSEL=%0b PENABLE=%0b PREADY=%0b PSLVERR=%0b",
                 vif.PSEL, vif.PENABLE, vif.PREADY, vif.PSLVERR);
end
*/
    //============================================================
    // 1. During reset, bus should be idle
    //============================================================
    property p_reset_idle;
        @(posedge vif.PCLK)
        !vif.PRESETn |-> (!vif.PSEL && !vif.PENABLE);
    endproperty

    a_reset_idle :
        assert property(p_reset_idle)
        else $error("APB: Bus not idle during reset");

    //============================================================
    // 2. PENABLE implies PSEL
    //============================================================
    property p_penable_implies_psel;
        @(posedge vif.PCLK)
        vif.PENABLE |-> vif.PSEL;
    endproperty

    a_penable_implies_psel :
        assert property(p_penable_implies_psel)
        else $error("APB: PENABLE asserted without PSEL");

    //============================================================
    // 3. Access phase must follow setup phase
    //============================================================
    property p_setup_to_access;
        @(posedge vif.PCLK)
        (vif.PSEL && !vif.PENABLE)
            |=> (vif.PSEL && vif.PENABLE);
    endproperty

    a_setup_to_access :
        assert property(p_setup_to_access)
        else $error("APB: Access phase did not follow setup phase");

    //============================================================
    // 4. PSEL must stay asserted during access
    //============================================================
    property p_psel_remains_asserted;
		@(posedge vif.PCLK)
		(vif.PSEL && vif.PENABLE && !vif.PREADY)
			|-> vif.PSEL;
	endproperty

	a_psel_remains_asserted :
		assert property(p_psel_remains_asserted)
          else $error("APB: PSEL deasserted before transfer completed");

    //============================================================
    // 5. Address must remain stable until transfer completes
    //============================================================
    property p_addr_stable;
        @(posedge vif.PCLK)
        (vif.PSEL && vif.PENABLE && !vif.PREADY)
            |-> $stable(vif.PADDR);
    endproperty

    a_addr_stable :
        assert property(p_addr_stable)
        else $error("APB: PADDR changed before transfer completed");

    //============================================================
    // 6. Control signals remain stable while waiting
    //============================================================
    property p_ctrl_stable;
        @(posedge vif.PCLK)
        (vif.PSEL && vif.PENABLE && !vif.PREADY)
            |-> ($stable(vif.PWRITE) &&
                 $stable(vif.PPROT)  &&
                 $stable(vif.PSTRB)  &&
                 $stable(vif.PWDATA));
    endproperty

    a_ctrl_stable :
        assert property(p_ctrl_stable)
        else $error("APB: Control signals changed during wait state");



    //============================================================
    // 7. PSLVERR only valid during transfer completion
    //============================================================
    property p_pslverr_valid;
        @(posedge vif.PCLK)
        vif.PSLVERR |-> (vif.PSEL && vif.PENABLE && vif.PREADY);
    endproperty

    a_pslverr_valid :
        assert property(p_pslverr_valid)
        else $error("APB: PSLVERR asserted outside transfer completion");


//8.
property p_no_unknown_ctrl;

@(posedge vif.PCLK)

vif.PSEL |->
!$isunknown({
    vif.PADDR,
    vif.PWRITE,
    vif.PENABLE
});

endproperty
a_no_unknown_ctrl:          
assert property(p_no_unknown_ctrl)
        else $error("X value occured");

//9.
property p_prdata_known;

@(posedge vif.PCLK)

  (vif.PSEL && vif.PENABLE && vif.PREADY && !vif.PWRITE)
    |->
!$isunknown(vif.PRDATA);

endproperty
 a_prdata_known: 
assert property(p_prdata_known)
        else $error("PRDATA not known correctly");
//10.
property p_pwdata_known;

@(posedge vif.PCLK)

(vif.PSEL && vif.PWRITE)
|->
!$isunknown(vif.PWDATA);

endproperty
  a_pwdata_known:
assert property(p_pwdata_known)
        else $error("PWDATA not known correctly");
endmodule

