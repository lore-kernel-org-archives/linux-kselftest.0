Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754608;
	b=0y3tcxxqkYKhe8w+7B9E3qkgauAtdYCv93fxvR5lj0jWSpImPSLT6FexAS4P2JBSSdXU
	 7O1mOLLy+UsFoVVFMt0vIYmUvvPP5lvnY3/mAhMnof2OsA3ud31KCS+BCNco9DWQ90HGr
	 +aT9t4DbnREX+SEFLoPaYyMvRFD7DakNVuPR7SGAWy4ZTOun4pmtf7V9Hv1wQwuS+fHbi
	 vr13L8v/RojWsRFPai0zP0he1kEIry25MxKGBv2Ov0UfPgXbcs2JcnAayB4gtkxgvnSnP
	 ifJdJdMvTC8OtXMDQqfPvwy+E3uABoFVwJ0MOaIHFiEGd/JwiKzfVS+8C3KqO72l3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754608;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-JNJ;
	bh=NnN2PZC91odeC44iQ/HkYA1mb7K0BEsI9JqsaIolhvs=;
	b=39iqniPbqsI4UdRMOCh1qH9RuBSCpnyUl8eIXfWhcMOdjDpAU7Q/wIO4EAVpvyWK37Dc
	 C/nuBDEyjDw1IqkIw64y1tqw5ubt6lVw6aXSAPqTQXsgS9UbclQ2usQXIOBmV4mbGEL4F
	 9hdGBa683KHGsSjPx7HBBofc0pCYPf0KV/5xhwIlH5+MeIHosvw5VtFM+8QX7gLeM17w/
	 wFgj0MhySAlwPPiVgEmi1b3/3mkkJwAPfqADhk7/XdFwU49MJRdjEoBoGZRMHXj2zC5lu
	 qHfrAAdU2Uvdy9unz+RivriY3QUjGgrQ/0amDK9eKxqcL+stOHS9iaV9Muc6xctGHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=kTDEpJ4O;
	arc=none smtp.remote-ip=57.103.68.77
Received: from outbound.mr.icloud.com (mr-2001d-snip4-4.eps.apple.com [57.103.68.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37282606A339
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 18:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37282606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=kTDEpJ4O
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-3 (Postfix) with ESMTPS id 9AE0E1800104;
	Tue, 08 Dec 2026 18:30:04 +0000 (UTC)
X-ICL-RepId: 01a256eb-8204-7f39-a694-eeeff31bf44f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796754606; x=1828290606; bh=NnN2PZC91odeC44iQ/HkYA1mb7K0BEsI9JqsaIolhvs=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=kTDEpJ4OtgH9fAsIMuD0nUqedCCW1RxM2elqGttxImBDFYDBabzq0u1o0eduKO8nj5TDQzwfvppeKOjpJq2s8Wy9zHGK74VaD71LWwGat9JzPi3jGZ2kpBApL6rDl+UUKWAv9/iCokaj/+uIRleAb2/rtuEUHzm7xa7AhkJF56O0EaiqSpHxPBLyPtHN1TQIY5MnRhbNB6A2jD3VngxlCDTLP6o8fGUrAQTtGXlevttp82CQJrPew3nJ6Zw+M8TOdATq5CDBP5q4EM9IeO5l5SenzGTnOXEdzBOC7EZ3DuYo0D3j11iMeYME7Y3kTJDILC+9p7pvR25hb8NN0+3nFw==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-3 (Postfix) with ESMTPSA id 79B111800499;
	Tue, 08 Dec 2026 18:30:01 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH net-next v6 2/2] selftests: net: pmtu: Add IPv6 multipath tests
Date: Tue,  8 Dec 2026 21:29:40 +0300
Message-ID: <20261208182940.78609-3-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208182940.78609-1-deliran@verdict.gg>
References: <20261208182940.78609-1-deliran@verdict.gg>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ojrYarFOF8o6OMtl6xhOagq8h4tuNLW0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfX8tZ05idiVW+7
 L2EJdIUh0OhA/PRucrTxcDoiBi7AJ2/KTmCp1IG+jB3bh4Kxmyrt31h+YX4H8wKqFpRQ/qeBVp7
 GNoOYj1QQ4C12kjT331JwVcCAfsgYUBuHizwguSYBEkJkEfaZDUVvrW8UjFUonviJbjh4S7nJOm
 oVnzPrpHXpZuDWYPtnHOOntasyyFKMojEAQz4BEs5mgu6suWVLqXvPryus+EFQQwLGt5x2lE+Wf
 oCAwiv32rb5RZnOKNH2FYJim/6FgtheoRCvAzepfsmygczgnm6eHwzlTTJcdiS5Us8VGB1sWOE/
 Uy7S+vVDMfz8hA6sz/WvM30VQf1UNeOKWpzmXiGo3GR/3C69U7V1ga2Po6B47E=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfX/6I2L6qwHGex
 dYtGKLoyE5BpWUrbpOkY20zIhmqTwRS5FLDWxN3TYjVb5eVhSdAKfvYNtm7uJaGw5l0w2uG7hhq
 811qYAzhG9WNPeZst5cFJMZWB8pKfOo=
X-Proofpoint-GUID: ojrYarFOF8o6OMtl6xhOagq8h4tuNLW0
X-Authority-Info-Out: v=2.4 cv=Bs4IUoX5 c=1 sm=1 tr=0 ts=6b184cad
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=n4j2meYs4cM6Nswp5Wgl:22 a=Yl5iA8-PW_Y7gXrYGfMA:9
X-JNJ: AAAAAAABruc900Xd3pCtxpnWAi4Dx/Fx55zN0cXymONq9rvyGt9LfnveQiG15OkQLPENHZ
 67mHHhiY8MuXvToqOWl45u4slEkZ92A78AXw5dU+rPygFuWhFaKQS9qwJ7iM08vLkRySbX
 jPIZqQ9S+vSH1+jDjFav84tGr8LhOSqsxB4nvwcxf30qlNSFxWo6QCOjP0SZnJI2+DenUz
 JGX9dmoqZapqovM639h0TDVVIg71gfg8lrGOwTESQem/RqMKpakyeTo8ng7v/kUZFP7MK5
 IPLAsEytKto2Cx0w4dBkNyqS9bVGhwwWr+hrT37+7khdJ6PvUQJLGVpI1kkNCq9f3XBc9L
 w/BHtPJVsWbIxYuNODDQtPJAio7IKlCGrA277tHMlPGhqfMGZTaBRgrOGFlmm58BZdPW7d
 pu0BlHULyAjsFt8quLgDWjSKB5yVCiVm4sY9aEkBnTPt1VjRRAh281iC9LFla3hYDdOjpR
 ov74eOa2JOCYNwwRFRnrUYYmB9E1JlRuuJXryVNsT6G91Aul6RVhrcIfsCN1jC0YXgbLhI
 9ixeqEf+ghB0/UVVVGX+mkzzvYWs4NZN96atP6CiMBlsEvM89DrAgQl8IgAPqga53lSHhx
 en+nm9Kil4AjsePJ2Rfe9wp6eQp1QBQZwsgki4nd6JmbIV1qk7+9kQ93OvmURcolpJaADd
 1WM0r5DLfMzq9169n7CmQf/NTZYYLCAA87aI7tUEIEMB4xDUEI9iVNK/bA7zqwKVob7RtG
 aNFTEfGAfRbkghSloBggs25emxTN394+6xKYumfli73vqYAfxv7kckW6oIHdMrrn7wThna
 82O4T4IaxR52JkB7bxy8balCBxUvgq9U8zDha66DrA==

Share the IPv4 multipath PMTU tests with IPv6. With an MTU of 1500
behind both routers, check that one oversized ping creates a PMTU
exception of 1500 on both paths.

For the asymmetric case, use IPv6 flow labels to send one ping through
each router. R1 reports an MTU of 1400. Only the path through R1 should
cache that value because the link from the host to R2 has an MTU of
1350. R2 then reports an MTU of 1300, which both paths should cache.

Use ICMP datagram sockets for ping. With a raw socket, rawv6_err() can
process the same Packet Too Big a second time. Its lookup can select the
other path and make the test pass without the fix.

Without the preceding fix, both IPv6 tests fail with legacy nexthops and
with nexthop objects.

Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
---
 tools/testing/selftests/net/pmtu.sh | 253 +++++++++++++++++++++-------
 1 file changed, 194 insertions(+), 59 deletions(-)

diff --git a/tools/testing/selftests/net/pmtu.sh b/tools/testing/selftests/net/pmtu.sh
index a5d602a453c9..8fcf426a93ff 100755
--- a/tools/testing/selftests/net/pmtu.sh
+++ b/tools/testing/selftests/net/pmtu.sh
@@ -204,12 +204,18 @@
 #	addresses have multipath routes to each other, b_r1 mtu = 1500.
 #	Check that PMTU exceptions are created for both paths.
 #
+# - pmtu_ipv6_mp_exceptions
+#	Same as above but with IPv6
+#
 # - pmtu_ipv4_mp_asym_exceptions
 #	Same topology as pmtu_ipv4_mp_exceptions, with b_r1 mtu = 1400,
 #	a_r2 mtu = 1350 and b_r2 mtu = 1300. Pick a flow through each router
 #	and check that a Fragmentation Needed from R1 creates a PMTU
 #	exception on the path via R1 only, as the path via R2 can't carry
 #	1400, then that a flow through R2 lowers the PMTU of both paths
+#
+# - pmtu_ipv6_mp_asym_exceptions
+#	Same as above but with IPv6
 
 source lib.sh
 
@@ -280,7 +286,9 @@ tests="
 	pmtu_ipv4_route_change		ipv4: PMTU exception w/route replace	1
 	pmtu_ipv6_route_change		ipv6: PMTU exception w/route replace	1
 	pmtu_ipv4_mp_exceptions		ipv4: PMTU multipath nh exceptions	1
-	pmtu_ipv4_mp_asym_exceptions	ipv4: PMTU multipath exceptions, asym MTU	1"
+	pmtu_ipv6_mp_exceptions		ipv6: PMTU multipath nh exceptions	1
+	pmtu_ipv4_mp_asym_exceptions	ipv4: PMTU multipath exceptions, asym MTU	1
+	pmtu_ipv6_mp_asym_exceptions	ipv6: PMTU multipath exceptions, asym MTU	1"
 
 # Addressing and routing for tests with routers: four network segments, with
 # index SEGMENT between 1 and 4, a common prefix (PREFIX4 or PREFIX6) and an
@@ -361,6 +369,9 @@ host4_a_addr="192.168.99.99"
 host4_a_net="192.168.97"
 host4_b_addr="192.168.88.88"
 
+host6_a_addr="fc00:1000::a"
+host6_b_addr="fc00:1001::b"
+
 dummy6_0_prefix="fc00:1000::"
 dummy6_1_prefix="fc00:1001::"
 dummy6_mask="64"
@@ -1003,49 +1014,119 @@ setup_ovs_bridge() {
 }
 
 setup_multipath_new() {
-	# Set up host A with multipath routes to host B host4_b_addr
-	run_cmd ${ns_a} ip addr add ${host4_a_addr} dev lo
-	run_cmd ${ns_a} ip nexthop add id 401 via ${prefix4}.${a_r1}.2 dev veth_A-R1
-	run_cmd ${ns_a} ip nexthop add id 402 via ${prefix4}.${a_r2}.2 dev veth_A-R2
-	run_cmd ${ns_a} ip nexthop add id 403 group 401/402
-	run_cmd ${ns_a} ip route add ${host4_b_addr} src ${host4_a_addr} nhid 403
+	family=${1}
 
-	# Set up host B with multipath routes to host A host4_a_addr
-	run_cmd ${ns_b} ip addr add ${host4_b_addr} dev lo
-	run_cmd ${ns_b} ip nexthop add id 401 via ${prefix4}.${b_r1}.2 dev veth_B-R1
-	run_cmd ${ns_b} ip nexthop add id 402 via ${prefix4}.${b_r2}.2 dev veth_B-R2
-	run_cmd ${ns_b} ip nexthop add id 403 group 401/402
-	run_cmd ${ns_b} ip route add ${host4_a_addr} src ${host4_b_addr} nhid 403
+	if [ ${family} -eq 4 ]; then
+		host_a_addr=${host4_a_addr}
+		host_b_addr=${host4_b_addr}
+		nodad=""
+		nh_a_r1=${prefix4}.${a_r1}.2
+		nh_a_r2=${prefix4}.${a_r2}.2
+		nh_b_r1=${prefix4}.${b_r1}.2
+		nh_b_r2=${prefix4}.${b_r2}.2
+	else
+		host_a_addr=${host6_a_addr}
+		host_b_addr=${host6_b_addr}
+		nodad="nodad"
+		nh_a_r1=${prefix6}:${a_r1}::2
+		nh_a_r2=${prefix6}:${a_r2}::2
+		nh_b_r1=${prefix6}:${b_r1}::2
+		nh_b_r2=${prefix6}:${b_r2}::2
+	fi
+
+	# Set up host A with multipath routes to host B host_b_addr
+	run_cmd ${ns_a} ip addr add ${host_a_addr} dev lo ${nodad}
+	run_cmd ${ns_a} ip nexthop add id ${family}01 via ${nh_a_r1} dev veth_A-R1
+	run_cmd ${ns_a} ip nexthop add id ${family}02 via ${nh_a_r2} dev veth_A-R2
+	run_cmd ${ns_a} ip nexthop add id ${family}03 group ${family}01/${family}02
+	run_cmd ${ns_a} ip route add ${host_b_addr} src ${host_a_addr} nhid ${family}03
+
+	# Set up host B with multipath routes to host A host_a_addr
+	run_cmd ${ns_b} ip addr add ${host_b_addr} dev lo ${nodad}
+	run_cmd ${ns_b} ip nexthop add id ${family}01 via ${nh_b_r1} dev veth_B-R1
+	run_cmd ${ns_b} ip nexthop add id ${family}02 via ${nh_b_r2} dev veth_B-R2
+	run_cmd ${ns_b} ip nexthop add id ${family}03 group ${family}01/${family}02
+	run_cmd ${ns_b} ip route add ${host_a_addr} src ${host_b_addr} nhid ${family}03
 }
 
 setup_multipath_old() {
-	# Set up host A with multipath routes to host B host4_b_addr
-	run_cmd ${ns_a} ip addr add ${host4_a_addr} dev lo
-	run_cmd ${ns_a} ip route add ${host4_b_addr} \
-			src ${host4_a_addr} \
-			nexthop via ${prefix4}.${a_r1}.2 weight 1 \
-			nexthop via ${prefix4}.${a_r2}.2 weight 1
+	family=${1}
+
+	if [ ${family} -eq 4 ]; then
+		host_a_addr=${host4_a_addr}
+		host_b_addr=${host4_b_addr}
+		nodad=""
+		nh_a_r1=${prefix4}.${a_r1}.2
+		nh_a_r2=${prefix4}.${a_r2}.2
+		nh_b_r1=${prefix4}.${b_r1}.2
+		nh_b_r2=${prefix4}.${b_r2}.2
+	else
+		host_a_addr=${host6_a_addr}
+		host_b_addr=${host6_b_addr}
+		nodad="nodad"
+		nh_a_r1=${prefix6}:${a_r1}::2
+		nh_a_r2=${prefix6}:${a_r2}::2
+		nh_b_r1=${prefix6}:${b_r1}::2
+		nh_b_r2=${prefix6}:${b_r2}::2
+	fi
+
+	# Set up host A with multipath routes to host B host_b_addr
+	run_cmd ${ns_a} ip addr add ${host_a_addr} dev lo ${nodad}
+	run_cmd ${ns_a} ip route add ${host_b_addr} \
+			src ${host_a_addr} \
+			nexthop via ${nh_a_r1} weight 1 \
+			nexthop via ${nh_a_r2} weight 1
 
-	# Set up host B with multipath routes to host A host4_a_addr
-	run_cmd ${ns_b} ip addr add ${host4_b_addr} dev lo
-	run_cmd ${ns_b} ip route add ${host4_a_addr} \
-			src ${host4_b_addr} \
-			nexthop via ${prefix4}.${b_r1}.2 weight 1 \
-			nexthop via ${prefix4}.${b_r2}.2 weight 1
+	# Set up host B with multipath routes to host A host_a_addr
+	run_cmd ${ns_b} ip addr add ${host_b_addr} dev lo ${nodad}
+	run_cmd ${ns_b} ip route add ${host_a_addr} \
+			src ${host_b_addr} \
+			nexthop via ${nh_b_r1} weight 1 \
+			nexthop via ${nh_b_r2} weight 1
 }
 
+
 setup_multipath() {
+	family="$1"
+
+	if [ ${family} -eq 4 ]; then
+		host_a_addr=${host4_a_addr}
+		host_b_addr=${host4_b_addr}
+		nh_r1_a=${prefix4}.${a_r1}.1
+		nh_r1_b=${prefix4}.${b_r1}.1
+		nh_r2_a=${prefix4}.${a_r2}.1
+		nh_r2_b=${prefix4}.${b_r2}.1
+	else
+		host_a_addr=${host6_a_addr}
+		host_b_addr=${host6_b_addr}
+		nh_r1_a=${prefix6}:${a_r1}::1
+		nh_r1_b=${prefix6}:${b_r1}::1
+		nh_r2_a=${prefix6}:${a_r2}::1
+		nh_r2_b=${prefix6}:${b_r2}::1
+	fi
+
 	if [ "$USE_NH" = "yes" ]; then
-		setup_multipath_new
+		setup_multipath_new ${family}
 	else
-		setup_multipath_old
+		setup_multipath_old ${family}
 	fi
 
 	# Set up routers with routes to dummies
-	run_cmd ${ns_r1} ip route add ${host4_a_addr} via ${prefix4}.${a_r1}.1
-	run_cmd ${ns_r2} ip route add ${host4_a_addr} via ${prefix4}.${a_r2}.1
-	run_cmd ${ns_r1} ip route add ${host4_b_addr} via ${prefix4}.${b_r1}.1
-	run_cmd ${ns_r2} ip route add ${host4_b_addr} via ${prefix4}.${b_r2}.1
+	run_cmd ${ns_r1} ip route add ${host_a_addr} via ${nh_r1_a}
+	run_cmd ${ns_r2} ip route add ${host_a_addr} via ${nh_r2_a}
+	run_cmd ${ns_r1} ip route add ${host_b_addr} via ${nh_r1_b}
+	run_cmd ${ns_r2} ip route add ${host_b_addr} via ${nh_r2_b}
+
+	# Allow ping sockets for both families so IPv6 handles each PTB once.
+	${ns_a} sysctl -q -w net.ipv4.ping_group_range="0 2147483647"
+}
+
+setup_multipath4() {
+	setup_multipath 4
+}
+
+setup_multipath6() {
+	setup_multipath 6
 }
 
 setup() {
@@ -2386,8 +2467,18 @@ test_pmtu_ipv6_route_change() {
 	test_pmtu_ipvX_route_change 6
 }
 
-test_pmtu_ipv4_mp_exceptions() {
-	setup namespaces routing multipath || return $ksft_skip
+test_pmtu_ipvX_mp_exceptions() {
+	family=${1}
+
+	if [ ${family} -eq 4 ]; then
+		ping=ping
+		dst="${host4_b_addr}"
+	else
+		ping=${ping6}
+		dst="${host6_b_addr}"
+	fi
+
+	setup namespaces routing multipath${family} || return $ksft_skip
 
 	trace "${ns_a}"  veth_A-R1    "${ns_r1}" veth_R1-A \
 	      "${ns_r1}" veth_R1-B    "${ns_b}"  veth_B-R1 \
@@ -2406,44 +2497,69 @@ test_pmtu_ipv4_mp_exceptions() {
 	mtu "${ns_b}"  veth_B-R2 1500
 
 	# Ping and expect two nexthop exceptions for two routes
-	run_cmd ${ns_a} ping -q -M want -i 0.1 -c 1 -s 1800 "${host4_b_addr}"
+	run_cmd ${ns_a} ${ping} -q -M want -i 0.1 -c 1 -s 1800 "${dst}"
 
 	# Check that exceptions have been created with the correct PMTU
-	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R1)"
-	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R2)"
+	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R1)"
+	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R2)"
 
 	check_pmtu_value "1500" "${pmtu_a_R1}" "exceeding MTU (veth_A-R1)" || return 1
 	check_pmtu_value "1500" "${pmtu_a_R2}" "exceeding MTU (veth_A-R2)" || return 1
 }
 
-# Pick a source address out of ${host4_a_net} for a flow from host A to
-# ${1} through ${2}: the IPv4 multipath hash covers addresses only by
-# default
+test_pmtu_ipv4_mp_exceptions() {
+	test_pmtu_ipvX_mp_exceptions 4
+}
+
+# Pick an IPv4 source address or an IPv6 flow label for a flow from host A
+# to ${2} through ${3}. Both ip and ping take the flow label in hex.
 mp_flow_via() {
-	dst="${1}"
-	oif="${2}"
+	family="${1}"
+	dst="${2}"
+	oif="${3}"
 
 	for i in $(seq 1 32); do
-		flow="${host4_a_net}.${i}"
-		${ns_a} ip route get ${dst} from ${flow} |
+		if [ ${family} -eq 4 ]; then
+			flow="${host4_a_net}.${i}"
+			lookup="from ${flow}"
+		else
+			flow="$(printf "0x%x" ${i})"
+			lookup="from ${host6_a_addr} ipproto 58 flowlabel ${flow}"
+		fi
+		${ns_a} ip route get ${dst} ${lookup} |
 			grep -q " dev ${oif} " && echo "${flow}" && return
 	done
 
 	return 1
 }
 
-test_pmtu_ipv4_mp_asym_exceptions() {
-	setup namespaces routing multipath || return $ksft_skip
+test_pmtu_ipvX_mp_asym_exceptions() {
+	family=${1}
+
+	if [ ${family} -eq 4 ]; then
+		ping=ping
+		dst="${host4_b_addr}"
+	else
+		ping=${ping6}
+		dst="${host6_b_addr}"
+	fi
+
+	setup namespaces routing multipath${family} || return $ksft_skip
 
 	trace "${ns_a}"  veth_A-R1    "${ns_r1}" veth_R1-A \
 	      "${ns_r1}" veth_R1-B    "${ns_b}"  veth_B-R1 \
 	      "${ns_a}"  veth_A-R2    "${ns_r2}" veth_R2-A \
 	      "${ns_r2}" veth_R2-B    "${ns_b}"  veth_B-R2
 
-	# Source addresses for mp_flow_via(), with routes back to them
-	run_cmd ${ns_a} ip route add local ${host4_a_net}.0/24 dev lo
-	run_cmd ${ns_r1} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r1}.1
-	run_cmd ${ns_r2} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r2}.1
+	if [ ${family} -eq 4 ]; then
+		# Source addresses for mp_flow_via(), with routes back to them
+		run_cmd ${ns_a} ip route add local ${host4_a_net}.0/24 dev lo
+		run_cmd ${ns_r1} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r1}.1
+		run_cmd ${ns_r2} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r2}.1
+	else
+		${ns_a} ip route get ${dst} ipproto 58 flowlabel 0x1 >/dev/null 2>&1 || {
+			err "  ip route get flowlabel not supported"; return $ksft_skip; }
+	fi
 
 	# Set up initial MTU values: 1400 behind R1, 1350 to R2, 1300 behind R2
 	mtu "${ns_a}"  veth_A-R1 2000
@@ -2456,29 +2572,48 @@ test_pmtu_ipv4_mp_asym_exceptions() {
 	mtu "${ns_r2}" veth_R2-B 1300
 	mtu "${ns_b}"  veth_B-R2 1300
 
-	flow_r1="$(mp_flow_via ${host4_b_addr} veth_A-R1)" || {
+	flow_r1="$(mp_flow_via ${family} ${dst} veth_A-R1)" || {
 		err "  no flow through veth_A-R1 found"; return 1; }
-	flow_r2="$(mp_flow_via ${host4_b_addr} veth_A-R2)" || {
+	flow_r2="$(mp_flow_via ${family} ${dst} veth_A-R2)" || {
 		err "  no flow through veth_A-R2 found"; return 1; }
+	if [ ${family} -eq 4 ]; then
+		ping_r1="${ping} -I ${flow_r1}"
+		ping_r2="${ping} -I ${flow_r2}"
+	else
+		ping_r1="${ping} -I ${host6_a_addr} -F ${flow_r1}"
+		ping_r2="${ping} -I ${host6_a_addr} -F ${flow_r2}"
+	fi
 
-	# A Fragmentation Needed from R1 is cached on the path via R1, not on
-	# the path via R2, whose link can't carry 1400
-	run_cmd ${ns_a} ping -I ${flow_r1} -q -M want -i 0.1 -c 1 -s 1800 "${host4_b_addr}"
+	# The error from R1 is cached on the path via R1, not on the path via
+	# R2, whose link can't carry 1400
+	run_cmd ${ns_a} ${ping_r1} -q -M want -i 0.1 -c 1 -s 1800 "${dst}"
 
-	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R1)"
-	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R2)"
+	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R1)"
+	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R2)"
 	check_pmtu_value "1400" "${pmtu_a_R1}" "exceeding MTU via R1 (veth_A-R1)" || return 1
 	check_pmtu_value "" "${pmtu_a_R2}" "exceeding MTU via R1 (veth_A-R2)" || return 1
 
 	# The lower MTU behind R2 lowers the PMTU of both paths
-	run_cmd ${ns_a} ping -I ${flow_r2} -q -M want -i 0.1 -c 1 -s 1280 "${host4_b_addr}"
+	run_cmd ${ns_a} ${ping_r2} -q -M want -i 0.1 -c 1 -s 1280 "${dst}"
 
-	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R1)"
-	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R2)"
+	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R1)"
+	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R2)"
 	check_pmtu_value "1300" "${pmtu_a_R1}" "exceeding MTU via R2 (veth_A-R1)" || return 1
 	check_pmtu_value "1300" "${pmtu_a_R2}" "exceeding MTU via R2 (veth_A-R2)" || return 1
 }
 
+test_pmtu_ipv4_mp_asym_exceptions() {
+	test_pmtu_ipvX_mp_asym_exceptions 4
+}
+
+test_pmtu_ipv6_mp_asym_exceptions() {
+	test_pmtu_ipvX_mp_asym_exceptions 6
+}
+
+test_pmtu_ipv6_mp_exceptions() {
+	test_pmtu_ipvX_mp_exceptions 6
+}
+
 usage() {
 	echo
 	echo "$0 [OPTIONS] [TEST]..."
-- 
2.56.0

