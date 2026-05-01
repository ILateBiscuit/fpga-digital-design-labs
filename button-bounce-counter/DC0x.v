module DC0x (
    input [3:0] x,
    input en,
    output [6:0] abcdefg
);
    wire [6:0] neg_abcdefg;
    wire [6:0] pre_abcdefg;

    /// \overline{en}
    wire n_en;
    F_NOR2 o_n_en (.a(en), .b(en), .y(n_en));

    //OUTPUT
    F_NOR2 a_out_n (.a(pre_abcdefg[0]), .b(pre_abcdefg[0]), .y(neg_abcdefg[6]));
    F_NOR2 a_out (.a(n_en), .b(neg_abcdefg[6]), .y(abcdefg[6]));
    
    F_NOR2 b_out_n (.a(pre_abcdefg[1]), .b(pre_abcdefg[1]), .y(neg_abcdefg[5]));
    F_NOR2 b_out (.a(n_en), .b(neg_abcdefg[5]), .y(abcdefg[5]));
    
    F_NOR2 c_out_n (.a(pre_abcdefg[2]), .b(pre_abcdefg[2]), .y(neg_abcdefg[4]));
    F_NOR2 c_out (.a(n_en), .b(neg_abcdefg[4]), .y(abcdefg[4]));
    
    F_NOR2 d_out_n (.a(pre_abcdefg[3]), .b(pre_abcdefg[3]), .y(neg_abcdefg[3]));
    F_NOR2 d_out (.a(n_en), .b(neg_abcdefg[3]), .y(abcdefg[3]));
    
    F_NOR2 e_out_n (.a(pre_abcdefg[4]), .b(pre_abcdefg[4]), .y(neg_abcdefg[2]));
    F_NOR2 e_out (.a(n_en), .b(neg_abcdefg[2]), .y(abcdefg[2]));
    
    F_NOR2 f_out_n (.a(pre_abcdefg[5]), .b(pre_abcdefg[5]), .y(neg_abcdefg[1]));
    F_NOR2 f_out (.a(n_en), .b(neg_abcdefg[1]), .y(abcdefg[1]));
    
    F_NOR2 g_out_n (.a(pre_abcdefg[6]), .b(pre_abcdefg[6]), .y(neg_abcdefg[0]));
    F_NOR2 g_out (.a(n_en), .b(neg_abcdefg[0]), .y(abcdefg[0]));
    

    // -------------------------------- A -----------------------------------
    // \overline{b}_3
    wire a_n_b3;
    F_NOR2 a_not_b3 (.a(x[3]), .b(x[3]), .y(a_n_b3));

    // \overline{b}_2
    wire a_n_b2;
    F_NOR2 a_not_b2 (.a(x[2]), .b(x[2]), .y(a_n_b2));

    // \overline{b}_1
    wire a_n_b1;
    F_NOR2 a_not_b1 (.a(x[1]), .b(x[1]), .y(a_n_b1));

    // \overline{b}_0
    wire a_n_b0;
    F_NOR2 a_not_b0 (.a(x[0]), .b(x[0]), .y(a_n_b0));

    // \overline{b_2 \lor b_0}
    wire a_t1;
    F_NOR2 a_nor_t1 (.a(x[2]), .b(x[0]), .y(a_t1));

    // \overline{b_3 \lor \overline{b}_1}
    wire a_t2;
    F_NOR2 a_nor_t2 (.a(x[3]), .b(a_n_b1), .y(a_t2));

    // \overline{b}_2 \lor \overline{b}_0
    wire a_nor_nb2_nb0;
    F_NOR2 a_nor_nb2_nb0_inst (.a(a_n_b2), .b(a_n_b0), .y(a_nor_nb2_nb0));
    wire a_or_nb2_nb0;
    F_NOR2 a_not_nb2_nb0_inst (.a(a_nor_nb2_nb0), .b(a_nor_nb2_nb0), .y(a_or_nb2_nb0));

    // \overline{b_3 \lor \overline{b}_2 \lor \overline{b}_0}
    wire a_t3;
    F_NOR2 a_nor_t3 (.a(x[3]), .b(a_or_nb2_nb0), .y(a_t3));

    // b_2 \lor b_1
    wire a_nor_b2_b1;
    F_NOR2 a_nor_b2_b1_inst (.a(x[2]), .b(x[1]), .y(a_nor_b2_b1));
    wire a_or_b2_b1;
    F_NOR2 a_not_b2_b1_inst (.a(a_nor_b2_b1), .b(a_nor_b2_b1), .y(a_or_b2_b1));

    // \overline{\overline{b}_3 \lor b_2 \lor b_1}
    wire a_t4;
    F_NOR2 a_nor_t4 (.a(a_n_b3), .b(a_or_b2_b1), .y(a_t4));

    // \overline{\overline{b}_3 \lor b_0}
    wire a_t5;
    F_NOR2 a_nor_t5 (.a(a_n_b3), .b(x[0]), .y(a_t5));

    // \overline{\overline{b}_2 \lor \overline{b}_1}
    wire a_t6;
    F_NOR2 a_nor_t6 (.a(a_n_b2), .b(a_n_b1), .y(a_t6));

    // T_1 \lor T_2
    wire a_nor_t1_t2;
    F_NOR2 a_nor_12 (.a(a_t1), .b(a_t2), .y(a_nor_t1_t2));
    wire a_or_t1_t2;
    F_NOR2 a_not_12 (.a(a_nor_t1_t2), .b(a_nor_t1_t2), .y(a_or_t1_t2));

    // T_3 \lor T_4
    wire a_nor_t3_t4;
    F_NOR2 a_nor_34 (.a(a_t3), .b(a_t4), .y(a_nor_t3_t4));
    wire a_or_t3_t4;
    F_NOR2 a_not_34 (.a(a_nor_t3_t4), .b(a_nor_t3_t4), .y(a_or_t3_t4));

    // T_5 \lor T_6
    wire a_nor_t5_t6;
    F_NOR2 a_nor_56 (.a(a_t5), .b(a_t6), .y(a_nor_t5_t6));
    wire a_or_t5_t6;
    F_NOR2 a_not_56 (.a(a_nor_t5_t6), .b(a_nor_t5_t6), .y(a_or_t5_t6));

    // T_1 \lor T_2 \lor T_3 \lor T_4
    wire a_nor_t1_t2_t3_t4;
    F_NOR2 a_nor_1234 (.a(a_or_t1_t2), .b(a_or_t3_t4), .y(a_nor_t1_t2_t3_t4));
    wire a_or_t1_t2_t3_t4;
    F_NOR2 a_not_1234 (.a(a_nor_t1_t2_t3_t4), .b(a_nor_t1_t2_t3_t4), .y(a_or_t1_t2_t3_t4));

    // a
    wire a_nor_final;
    F_NOR2 a_nor_final_inst (.a(a_or_t1_t2_t3_t4), .b(a_or_t5_t6), .y(a_nor_final));
    F_NOR2 a_not_final_inst (.a(a_nor_final), .b(a_nor_final), .y(pre_abcdefg[0]));


    // ------------------------------------------- B ----------------------------------

    // \overline{b}_3
    wire b_n_b3;
    F_NOR2 b_not_b3 (.a(x[3]), .b(x[3]), .y(b_n_b3));

    // \overline{b}_2
    wire b_n_b2;
    F_NOR2 b_not_b2 (.a(x[2]), .b(x[2]), .y(b_n_b2));

    // \overline{b}_1
    wire b_n_b1;
    F_NOR2 b_not_b1 (.a(x[1]), .b(x[1]), .y(b_n_b1));

    // \overline{b}_0
    wire b_n_b0;
    F_NOR2 b_not_b0 (.a(x[0]), .b(x[0]), .y(b_n_b0));

    // \overline{b_2 \lor b_0}
    wire b_t1;
    F_NOR2 b_nor_t1 (.a(x[2]), .b(x[0]), .y(b_t1));

    // b_1 \lor b_0
    wire b_nor_b1_b0;
    F_NOR2 b_nor_b1_b0_inst (.a(x[1]), .b(x[0]), .y(b_nor_b1_b0));
    wire b_or_b1_b0;
    F_NOR2 b_not_b1_b0_inst (.a(b_nor_b1_b0), .b(b_nor_b1_b0), .y(b_or_b1_b0));

    // \overline{b_3 \lor b_1 \lor b_0}
    wire b_t2;
    F_NOR2 b_nor_t2 (.a(x[3]), .b(b_or_b1_b0), .y(b_t2));

    // \overline{b}_1 \lor \overline{b}_0
    wire b_nor_nb1_nb0;
    F_NOR2 b_nor_nb1_nb0_inst (.a(b_n_b1), .b(b_n_b0), .y(b_nor_nb1_nb0));
    wire b_or_nb1_nb0;
    F_NOR2 b_not_nb1_nb0_inst (.a(b_nor_nb1_nb0), .b(b_nor_nb1_nb0), .y(b_or_nb1_nb0));

    // \overline{b_3 \lor \overline{b}_1 \lor \overline{b}_0}
    wire b_t3;
    F_NOR2 b_nor_t3 (.a(x[3]), .b(b_or_nb1_nb0), .y(b_t3));

    // b_1 \lor \overline{b}_0
    wire b_nor_b1_nb0;
    F_NOR2 b_nor_b1_nb0_inst (.a(x[1]), .b(b_n_b0), .y(b_nor_b1_nb0));
    wire b_or_b1_nb0;
    F_NOR2 b_not_b1_nb0_inst (.a(b_nor_b1_nb0), .b(b_nor_b1_nb0), .y(b_or_b1_nb0));

    // \overline{\overline{b}_3 \lor b_1 \lor \overline{b}_0}
    wire b_t4;
    F_NOR2 b_nor_t4 (.a(b_n_b3), .b(b_or_b1_nb0), .y(b_t4));

    // \overline{b_3 \lor b_2}
    wire b_t5;
    F_NOR2 b_nor_t5 (.a(x[3]), .b(x[2]), .y(b_t5));

    // T_1 \lor T_2
    wire b_nor_t1_t2;
    F_NOR2 b_nor_12 (.a(b_t1), .b(b_t2), .y(b_nor_t1_t2));
    wire b_or_t1_t2;
    F_NOR2 b_not_12 (.a(b_nor_t1_t2), .b(b_nor_t1_t2), .y(b_or_t1_t2));

    // T_3 \lor T_4
    wire b_nor_t3_t4;
    F_NOR2 b_nor_34 (.a(b_t3), .b(b_t4), .y(b_nor_t3_t4));
    wire b_or_t3_t4;
    F_NOR2 b_not_34 (.a(b_nor_t3_t4), .b(b_nor_t3_t4), .y(b_or_t3_t4));

    // T_1 \lor T_2 \lor T_3 \lor T_4
    wire b_nor_t1_t2_t3_t4;
    F_NOR2 b_nor_1234 (.a(b_or_t1_t2), .b(b_or_t3_t4), .y(b_nor_t1_t2_t3_t4));
    wire b_or_t1_t2_t3_t4;
    F_NOR2 b_not_1234 (.a(b_nor_t1_t2_t3_t4), .b(b_nor_t1_t2_t3_t4), .y(b_or_t1_t2_t3_t4));

    // b
    wire b_nor_final;
    F_NOR2 b_nor_final_inst (.a(b_or_t1_t2_t3_t4), .b(b_t5), .y(b_nor_final));
    F_NOR2 b_not_final_inst (.a(b_nor_final), .b(b_nor_final), .y(pre_abcdefg[1]));


    // ----------------------------- C -------------------------------------------------

    // \overline{b}_3
    wire c_n_b3;
    F_NOR2 c_not_b3 (.a(x[3]), .b(x[3]), .y(c_n_b3));

    // \overline{b}_2
    wire c_n_b2;
    F_NOR2 c_not_b2 (.a(x[2]), .b(x[2]), .y(c_n_b2));

    // \overline{b}_1
    wire c_n_b1;
    F_NOR2 c_not_b1 (.a(x[1]), .b(x[1]), .y(c_n_b1));

    // \overline{b}_0
    wire c_n_b0;
    F_NOR2 c_not_b0 (.a(x[0]), .b(x[0]), .y(c_n_b0));

    // \overline{b_3 \lor \overline{b}_2}
    wire c_t1;
    F_NOR2 c_nor_t1 (.a(x[3]), .b(c_n_b2), .y(c_t1));

    // \overline{\overline{b}_3 \lor b_2}
    wire c_t2;
    F_NOR2 c_nor_t2 (.a(c_n_b3), .b(x[2]), .y(c_t2));

    // \overline{b_1 \lor \overline{b}_0}
    wire c_t3;
    F_NOR2 c_nor_t3 (.a(x[1]), .b(c_n_b0), .y(c_t3));

    // \overline{b_3 \lor b_1}
    wire c_t4;
    F_NOR2 c_nor_t4 (.a(x[3]), .b(x[1]), .y(c_t4));

    // \overline{b_3 \lor \overline{b}_0}
    wire c_t5;
    F_NOR2 c_nor_t5 (.a(x[3]), .b(c_n_b0), .y(c_t5));

    // T_1 \lor T_2
    wire c_nor_t1_t2;
    F_NOR2 c_nor_12 (.a(c_t1), .b(c_t2), .y(c_nor_t1_t2));
    wire c_or_t1_t2;
    F_NOR2 c_not_12 (.a(c_nor_t1_t2), .b(c_nor_t1_t2), .y(c_or_t1_t2));

    // T_3 \lor T_4
    wire c_nor_t3_t4;
    F_NOR2 c_nor_34 (.a(c_t3), .b(c_t4), .y(c_nor_t3_t4));
    wire c_or_t3_t4;
    F_NOR2 c_not_34 (.a(c_nor_t3_t4), .b(c_nor_t3_t4), .y(c_or_t3_t4));

    // T_1 \lor T_2 \lor T_3 \lor T_4
    wire c_nor_t1_t2_t3_t4;
    F_NOR2 c_nor_1234 (.a(c_or_t1_t2), .b(c_or_t3_t4), .y(c_nor_t1_t2_t3_t4));
    wire c_or_t1_t2_t3_t4;
    F_NOR2 c_not_1234 (.a(c_nor_t1_t2_t3_t4), .b(c_nor_t1_t2_t3_t4), .y(c_or_t1_t2_t3_t4));

    // c
    wire c_nor_final;
    F_NOR2 c_nor_final_inst (.a(c_or_t1_t2_t3_t4), .b(c_t5), .y(c_nor_final));
    F_NOR2 c_not_final_inst (.a(c_nor_final), .b(c_nor_final), .y(pre_abcdefg[2]));


    // ------------------------------------------------ D ----------------------------------

    // \overline{b}_3
    wire d_n_b3;
    F_NOR2 d_not_b3 (.a(x[3]), .b(x[3]), .y(d_n_b3));

    // \overline{b}_2
    wire d_n_b2;
    F_NOR2 d_not_b2 (.a(x[2]), .b(x[2]), .y(d_n_b2));

    // \overline{b}_1
    wire d_n_b1;
    F_NOR2 d_not_b1 (.a(x[1]), .b(x[1]), .y(d_n_b1));

    // \overline{b}_0
    wire d_n_b0;
    F_NOR2 d_not_b0 (.a(x[0]), .b(x[0]), .y(d_n_b0));

    // \overline{\overline{b}_3 \lor b_1}
    wire d_t1;
    F_NOR2 d_nor_t1 (.a(d_n_b3), .b(x[1]), .y(d_t1));

    // b_1 \lor \overline{b}_0
    wire d_nor_b1_nb0;
    F_NOR2 d_nor_b1_nb0_inst (.a(x[1]), .b(d_n_b0), .y(d_nor_b1_nb0));
    wire d_or_b1_nb0;
    F_NOR2 d_not_b1_nb0_inst (.a(d_nor_b1_nb0), .b(d_nor_b1_nb0), .y(d_or_b1_nb0));

    // \overline{\overline{b}_2 \lor b_1 \lor \overline{b}_0}
    wire d_t2;
    F_NOR2 d_nor_t2 (.a(d_n_b2), .b(d_or_b1_nb0), .y(d_t2));

    // \overline{b}_1 \lor b_0
    wire d_nor_nb1_b0;
    F_NOR2 d_nor_nb1_b0_inst (.a(d_n_b1), .b(x[0]), .y(d_nor_nb1_b0));
    wire d_or_nb1_b0;
    F_NOR2 d_not_nb1_b0_inst (.a(d_nor_nb1_b0), .b(d_nor_nb1_b0), .y(d_or_nb1_b0));

    // \overline{\overline{b}_2 \lor \overline{b}_1 \lor b_0}
    wire d_t3;
    F_NOR2 d_nor_t3 (.a(d_n_b2), .b(d_or_nb1_b0), .y(d_t3));

    // \overline{b}_1 \lor \overline{b}_0
    wire d_nor_nb1_nb0;
    F_NOR2 d_nor_nb1_nb0_inst (.a(d_n_b1), .b(d_n_b0), .y(d_nor_nb1_nb0));
    wire d_or_nb1_nb0;
    F_NOR2 d_not_nb1_nb0_inst (.a(d_nor_nb1_nb0), .b(d_nor_nb1_nb0), .y(d_or_nb1_nb0));

    // \overline{b_2 \lor \overline{b}_1 \lor \overline{b}_0}
    wire d_t4;
    F_NOR2 d_nor_t4 (.a(x[2]), .b(d_or_nb1_nb0), .y(d_t4));

    // b_2 \lor b_0
    wire d_nor_b2_b0;
    F_NOR2 d_nor_b2_b0_inst (.a(x[2]), .b(x[0]), .y(d_nor_b2_b0));
    wire d_or_b2_b0;
    F_NOR2 d_not_b2_b0_inst (.a(d_nor_b2_b0), .b(d_nor_b2_b0), .y(d_or_b2_b0));

    // \overline{b_3 \lor b_2 \lor b_0}
    wire d_t5;
    F_NOR2 d_nor_t5 (.a(x[3]), .b(d_or_b2_b0), .y(d_t5));

    // T_1 \lor T_2
    wire d_nor_t1_t2;
    F_NOR2 d_nor_12 (.a(d_t1), .b(d_t2), .y(d_nor_t1_t2));
    wire d_or_t1_t2;
    F_NOR2 d_not_12 (.a(d_nor_t1_t2), .b(d_nor_t1_t2), .y(d_or_t1_t2));

    // T_3 \lor T_4
    wire d_nor_t3_t4;
    F_NOR2 d_nor_34 (.a(d_t3), .b(d_t4), .y(d_nor_t3_t4));
    wire d_or_t3_t4;
    F_NOR2 d_not_34 (.a(d_nor_t3_t4), .b(d_nor_t3_t4), .y(d_or_t3_t4));

    // T_1 \lor T_2 \lor T_3 \lor T_4
    wire d_nor_t1_t2_t3_t4;
    F_NOR2 d_nor_1234 (.a(d_or_t1_t2), .b(d_or_t3_t4), .y(d_nor_t1_t2_t3_t4));
    wire d_or_t1_t2_t3_t4;
    F_NOR2 d_not_1234 (.a(d_nor_t1_t2_t3_t4), .b(d_nor_t1_t2_t3_t4), .y(d_or_t1_t2_t3_t4));

    // d
    wire d_nor_final;
    F_NOR2 d_nor_final_inst (.a(d_or_t1_t2_t3_t4), .b(d_t5), .y(d_nor_final));
    F_NOR2 d_not_final_inst (.a(d_nor_final), .b(d_nor_final), .y(pre_abcdefg[3]));


    // ------------------------------------------------ E ----------------------------

    // \overline{b}_3
    wire e_n_b3;
    F_NOR2 e_not_b3 (.a(x[3]), .b(x[3]), .y(e_n_b3));

    // \overline{b}_2
    wire e_n_b2;
    F_NOR2 e_not_b2 (.a(x[2]), .b(x[2]), .y(e_n_b2));

    // \overline{b}_1
    wire e_n_b1;
    F_NOR2 e_not_b1 (.a(x[1]), .b(x[1]), .y(e_n_b1));

    // \overline{b}_0
    wire e_n_b0;
    F_NOR2 e_not_b0 (.a(x[0]), .b(x[0]), .y(e_n_b0));

    // \overline{b_2 \lor b_0}
    wire e_t1;
    F_NOR2 e_nor_t1 (.a(x[2]), .b(x[0]), .y(e_t1));

    // \overline{\overline{b}_1 \lor b_0}
    wire e_t2;
    F_NOR2 e_nor_t2 (.a(e_n_b1), .b(x[0]), .y(e_t2));

    // \overline{\overline{b}_3 \lor \overline{b}_1}
    wire e_t3;
    F_NOR2 e_nor_t3 (.a(e_n_b3), .b(e_n_b1), .y(e_t3));

    // \overline{\overline{b}_3 \lor \overline{b}_2}
    wire e_t4;
    F_NOR2 e_nor_t4 (.a(e_n_b3), .b(e_n_b2), .y(e_t4));

    // T_1 \lor T_2
    wire e_nor_t1_t2;
    F_NOR2 e_nor_12 (.a(e_t1), .b(e_t2), .y(e_nor_t1_t2));
    wire e_or_t1_t2;
    F_NOR2 e_not_12 (.a(e_nor_t1_t2), .b(e_nor_t1_t2), .y(e_or_t1_t2));

    // T_3 \lor T_4
    wire e_nor_t3_t4;
    F_NOR2 e_nor_34 (.a(e_t3), .b(e_t4), .y(e_nor_t3_t4));
    wire e_or_t3_t4;
    F_NOR2 e_not_34 (.a(e_nor_t3_t4), .b(e_nor_t3_t4), .y(e_or_t3_t4));

    // e
    wire e_nor_final;
    F_NOR2 e_nor_final_inst (.a(e_or_t1_t2), .b(e_or_t3_t4), .y(e_nor_final));
    F_NOR2 e_not_final_inst (.a(e_nor_final), .b(e_nor_final), .y(pre_abcdefg[4]));


    // ------------------------------------ F --------------------------------------------

    // \overline{b}_3
    wire f_n_b3;
    F_NOR2 f_not_b3 (.a(x[3]), .b(x[3]), .y(f_n_b3));

    // \overline{b}_2
    wire f_n_b2;
    F_NOR2 f_not_b2 (.a(x[2]), .b(x[2]), .y(f_n_b2));

    // \overline{b}_1
    wire f_n_b1;
    F_NOR2 f_not_b1 (.a(x[1]), .b(x[1]), .y(f_n_b1));

    // \overline{b}_0
    wire f_n_b0;
    F_NOR2 f_not_b0 (.a(x[0]), .b(x[0]), .y(f_n_b0));

    // \overline{b_1 \lor b_0}
    wire f_t1;
    F_NOR2 f_nor_t1 (.a(x[1]), .b(x[0]), .y(f_t1));

    // \overline{\overline{b}_3 \lor b_2}
    wire f_t2;
    F_NOR2 f_nor_t2 (.a(f_n_b3), .b(x[2]), .y(f_t2));

    // \overline{\overline{b}_3 \lor \overline{b}_1}
    wire f_t3;
    F_NOR2 f_nor_t3 (.a(f_n_b3), .b(f_n_b1), .y(f_t3));

    // \overline{b}_2 \lor b_1
    wire f_nor_nb2_b1;
    F_NOR2 f_nor_nb2_b1_inst (.a(f_n_b2), .b(x[1]), .y(f_nor_nb2_b1));
    wire f_or_nb2_b1;
    F_NOR2 f_not_nb2_b1_inst (.a(f_nor_nb2_b1), .b(f_nor_nb2_b1), .y(f_or_nb2_b1));

    // \overline{b_3 \lor \overline{b}_2 \lor b_1}
    wire f_t4;
    F_NOR2 f_nor_t4 (.a(x[3]), .b(f_or_nb2_b1), .y(f_t4));

    // \overline{b}_1 \lor b_0
    wire f_nor_nb1_b0;
    F_NOR2 f_nor_nb1_b0_inst (.a(f_n_b1), .b(x[0]), .y(f_nor_nb1_b0));
    wire f_or_nb1_b0;
    F_NOR2 f_not_nb1_b0_inst (.a(f_nor_nb1_b0), .b(f_nor_nb1_b0), .y(f_or_nb1_b0));

    // \overline{\overline{b}_2 \lor \overline{b}_1 \lor b_0}
    wire f_t5;
    F_NOR2 f_nor_t5 (.a(f_n_b2), .b(f_or_nb1_b0), .y(f_t5));

    // T_1 \lor T_2
    wire f_nor_t1_t2;
    F_NOR2 f_nor_12 (.a(f_t1), .b(f_t2), .y(f_nor_t1_t2));
    wire f_or_t1_t2;
    F_NOR2 f_not_12 (.a(f_nor_t1_t2), .b(f_nor_t1_t2), .y(f_or_t1_t2));

    // T_3 \lor T_4
    wire f_nor_t3_t4;
    F_NOR2 f_nor_34 (.a(f_t3), .b(f_t4), .y(f_nor_t3_t4));
    wire f_or_t3_t4;
    F_NOR2 f_not_34 (.a(f_nor_t3_t4), .b(f_nor_t3_t4), .y(f_or_t3_t4));

    // T_1 \lor T_2 \lor T_3 \lor T_4
    wire f_nor_t1_t2_t3_t4;
    F_NOR2 f_nor_1234 (.a(f_or_t1_t2), .b(f_or_t3_t4), .y(f_nor_t1_t2_t3_t4));
    wire f_or_t1_t2_t3_t4;
    F_NOR2 f_not_1234 (.a(f_nor_t1_t2_t3_t4), .b(f_nor_t1_t2_t3_t4), .y(f_or_t1_t2_t3_t4));

    // f
    wire f_nor_final;
    F_NOR2 f_nor_final_inst (.a(f_or_t1_t2_t3_t4), .b(f_t5), .y(f_nor_final));
    F_NOR2 f_not_final_inst (.a(f_nor_final), .b(f_nor_final), .y(pre_abcdefg[5]));


    // ----------------------------------------- G ------------------------------------------------

    // \overline{b}_3
    wire g_n_b3;
    F_NOR2 g_not_b3 (.a(x[3]), .b(x[3]), .y(g_n_b3));

    // \overline{b}_2
    wire g_n_b2;
    F_NOR2 g_not_b2 (.a(x[2]), .b(x[2]), .y(g_n_b2));

    // \overline{b}_1
    wire g_n_b1;
    F_NOR2 g_not_b1 (.a(x[1]), .b(x[1]), .y(g_n_b1));

    // \overline{b}_0
    wire g_n_b0;
    F_NOR2 g_not_b0 (.a(x[0]), .b(x[0]), .y(g_n_b0));

    // b_2 \lor b_1
    wire g_nor_b2_b1;
    F_NOR2 g_nor_b2_b1_inst (.a(x[2]), .b(x[1]), .y(g_nor_b2_b1));
    wire g_or_b2_b1;
    F_NOR2 g_not_b2_b1_inst (.a(g_nor_b2_b1), .b(g_nor_b2_b1), .y(g_or_b2_b1));

    // \overline{b_3 \lor b_2 \lor b_1}
    wire g_t1;
    F_NOR2 g_nor_t1 (.a(x[3]), .b(g_or_b2_b1), .y(g_t1));

    // \overline{b}_1 \lor \overline{b}_0
    wire g_nor_nb1_nb0;
    F_NOR2 g_nor_nb1_nb0_inst (.a(g_n_b1), .b(g_n_b0), .y(g_nor_nb1_nb0));
    wire g_or_nb1_nb0;
    F_NOR2 g_not_nb1_nb0_inst (.a(g_nor_nb1_nb0), .b(g_nor_nb1_nb0), .y(g_or_nb1_nb0));

    // \overline{b}_2 \lor \overline{b}_1 \lor \overline{b}_0
    wire g_nor_nb2_nb1_nb0;
    F_NOR2 g_nor_nb2_nb1_nb0_inst (.a(g_n_b2), .b(g_or_nb1_nb0), .y(g_nor_nb2_nb1_nb0));
    wire g_or_nb2_nb1_nb0;
    F_NOR2 g_not_nb2_nb1_nb0_inst (.a(g_nor_nb2_nb1_nb0), .b(g_nor_nb2_nb1_nb0), .y(g_or_nb2_nb1_nb0));

    // \overline{b_3 \lor \overline{b}_2 \lor \overline{b}_1 \lor \overline{b}_0}
    wire g_t2;
    F_NOR2 g_nor_t2 (.a(x[3]), .b(g_or_nb2_nb1_nb0), .y(g_t2));

    // b_1 \lor b_0
    wire g_nor_b1_b0;
    F_NOR2 g_nor_b1_b0_inst (.a(x[1]), .b(x[0]), .y(g_nor_b1_b0));
    wire g_or_b1_b0;
    F_NOR2 g_not_b1_b0_inst (.a(g_nor_b1_b0), .b(g_nor_b1_b0), .y(g_or_b1_b0));

    // \overline{b}_2 \lor b_1 \lor b_0
    wire g_nor_nb2_b1_b0;
    F_NOR2 g_nor_nb2_b1_b0_inst (.a(g_n_b2), .b(g_or_b1_b0), .y(g_nor_nb2_b1_b0));
    wire g_or_nb2_b1_b0;
    F_NOR2 g_not_nb2_b1_b0_inst (.a(g_nor_nb2_b1_b0), .b(g_nor_nb2_b1_b0), .y(g_or_nb2_b1_b0));

    // \overline{\overline{b}_3 \lor \overline{b}_2 \lor b_1 \lor b_0}
    wire g_t3;
    F_NOR2 g_nor_t3 (.a(g_n_b3), .b(g_or_nb2_b1_b0), .y(g_t3));

    // T_1 \lor T_2
    wire g_nor_t1_t2;
    F_NOR2 g_nor_12 (.a(g_t1), .b(g_t2), .y(g_nor_t1_t2));
    wire g_or_t1_t2;
    F_NOR2 g_not_12 (.a(g_nor_t1_t2), .b(g_nor_t1_t2), .y(g_or_t1_t2));

    // g
    F_NOR2 g_nor_final (.a(g_or_t1_t2), .b(g_t3), .y(pre_abcdefg[6]));

endmodule
module F_NOR2 (
    input wire a,
    input wire b,
    output wire y
);
    assign y = ~(a | b);
endmodule

