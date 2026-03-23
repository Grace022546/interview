//input clk 1MHz
//negative reset async reset
//output 2bit light RGY
//R 25s G 25s Y 10s
//reset選一個燈號
//2bit light_ew
//2bit light_ns
//red 30s green 20s yellow 10s




module(clk,rst_n,light)
    input clk,rst_n;
    output reg [1:0] light;

    reg [5:0] counter;

    reg div_clk;
    reg [18:0] div_counter;


    reg [1:0] state;
    reg [1:0] next_state;

    parameter 
              LIGHT_RED = 2'b00;
              LIGHT_GREEN = 2'b01;
              LIGHT_YELLOW = 2'b10;



    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            div_counter <= 0;
            div_clk <= 0;
        end
        else begin
            if(div_counter == 19'd499_999) begin 
                div_counter <= 0;
                div_clk <= ~div_clk;
            end
            else begin
                div_counter <= div_counter +1'b1;
                div_clk <= div_clk;
            end
        end
    end


    always@(posedge div_clk or negedge rst_n) begin
        if(!rst_n) begin
            counter <= 6'b0;
        end
        else begin
            if(counter==59) counter <= 6'b0;
            else counter <= counter + 6'd1;
        end
    end


    always@(posedge div_clk or negedge rst_n) begin
        if(!rst_n) begin
            state <= 2'd0;
        end
        else begin
           state <= next_state;
        end
    end

    always@(*) begin
        case(state)
        
            LIGHT_RED : begin
                if(counter==24) begin
                    next_state = LIGHT_GREEN;
                end
                else begin
                    next_state = LIGHT_RED;
                end
            end
            LIGHT_GREEN : begin
                if(counter==49) begin
                    next_state = LIGHT_YELLOW;
                end
                else begin
                    next_state = LIGHT_GREEN;
                end
            end
            LIGHT_YELLOW : begin
                if(counter==59) begin
                    next_state = LIGHT_RED;
                end
                else begin
                    next_state = LIGHT_YELLOW;
                end
            end
            default: begin
                    next_state = LIGHT_RED;
            end
        endcase
    end


    
    always@(posedge div_clk or negedge rst_n) begin
        if(!rst_n) begin
            light <= 2'd0;
        end
        else begin
            case(state) 
                LIGHT_RED : light <= 2'b01;
                LIGHT_GREEN : light <= 2'b10;
                LIGHT_YELLOW light <= 2'b11;
                default : light <= 2'b00;
            endcase
        end
    end

    
//2bit light_ew
//2bit light_ns
//red 30s green 20s yellow 10s
//state
//prompt



module(clk,rst_n,light_ew,light_ns)
    input clk,rst_n;
    output reg [1:0] light_ew;
    output reg [1:0] light_ns;

    reg [5:0] counter;


    reg div_clk;
    reg [18:0] div_counter;


    reg [1:0] state;
    reg [1:0] next_state;

    parameter 
              LIGHT_NS_G_EW_R = 2'b00;
              LIGHT_NS_Y_EW_R = 2'b01;
              LIGHT_NS_R_EW_G = 2'b10;
              LIGHT_NS_R_EW_Y = 2'b11;
              

    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            div_counter <= 0;
            div_clk <= 0;
        end
        else begin
            if(div_counter == 19'd499_999) begin 
                div_counter <= 0;
                div_clk <= ~div_clk;
            end
            else begin
                div_counter <= div_counter +1'b1;
                div_clk <= div_clk;
            end
        end
    end
//ns=G ew=R ns=20 ew=30
//ns=Y ew=R ns=30 ew=30
//ns=R ew=G ns=60 ew=50
//ns=R ew=Y ns=60 ew=60

    always@(posedge div_clk or negedge rst_n) begin
        if(!rst_n) begin
            counter <= 6'b0;
        end
        else begin
            if(counter==59) counter <= 6'b0;
            else counter <= counter + 6'd1;
        end
    end



    always@(posedge div_clk or negedge rst_n) begin
        if(!rst_n) begin
            state <= 2'd0;
        end
        else begin
           state <= next_state;
        end
    end

    always@(*) begin
        case(state)
        
            LIGHT_NS_G_EW_R : begin
                if(counter == 19) begin
                    next_state = LIGHT_NS_Y_EW_R;
                end
                else begin
                    next_state = LIGHT_NS_G_EW_R;
                end
            end
            LIGHT_NS_Y_EW_R : begin
                if(counter == 29) begin
                    next_state = LIGHT_NS_R_EW_G;
                end
                else begin
                    next_state = LIGHT_NS_Y_EW_R;
                end
            end
            LIGHT_NS_R_EW_G : begin
                if(counter == 49) begin
                    next_state = LIGHT_NS_R_EW_Y;
                end
                else begin
                    next_state = LIGHT_NS_R_EW_G;
                end
            end
            LIGHT_NS_R_EW_Y: begin
                if(counter == 59) begin
                    next_state = LIGHT_NS_G_EW_R;
                end
                else begin
                    next_state = LIGHT_NS_R_EW_Y;
                end
            end
            default: begin
                    next_state = LIGHT_NS_G_EW_R;
            end
        endcase
    end


    //R01_G10_Y11
    always@(posedge div_clk or negedge rst_n) begin
        if(!rst_n) begin
            light_ns <= 2'd0;
            light_ew <= 2'd0;
        end
        else begin
            case(state) 
                LIGHT_NS_G_EW_R : begin
                    light_ns <= 2'd10;
                    light_ew <= 2'd01;
                end
                LIGHT_NS_Y_EW_R : begin
                    light_ns <= 2'd11;
                    light_ew <= 2'd01;
                end
                LIGHT_NS_R_EW_G : begin
                    light_ns <= 2'd01;
                    light_ew <= 2'd10;
                end
                LIGHT_NS_R_EW_Y : begin
                    light_ns <= 2'd01;
                    light_ew <= 2'd11;
                end
                default : begin
                    light_ns <= 2'd0;
                    light_ew <= 2'd0;
                end
            endcase
        end
    end

    

endmodule

endmodule
