class apb_address_db extends uvm_object;

    `uvm_object_utils(apb_address_db)

    // Singleton instance
    static apb_address_db m_inst;

    // Queue of written addresses
    bit [31:0] addr_q[$];

    function new(string name="apb_address_db");
        super.new(name);
    endfunction

    // Get the singleton instance
    static function apb_address_db get();

        if (m_inst == null)
            m_inst = new("addr_db");

        return m_inst;

    endfunction

    // Add a new address (avoid duplicates)
    function void add(bit [31:0] addr);

        foreach(addr_q[i])
            if(addr_q[i] == addr)
                return;

        addr_q.push_back(addr);

    endfunction

    // Return a random address
    function bit get_random(output bit [31:0] addr);

        if(addr_q.size() == 0)
            return 0;

        addr = addr_q[$urandom_range(0, addr_q.size()-1)];
        return 1;

    endfunction

    // Clear the database
    function void clear();
        addr_q.delete();
    endfunction

    // Optional helper
    function int size();
        return addr_q.size();
    endfunction

endclass