Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240892;
	b=wFatlwaHGDgtEOAo1tWRZwVyLw4AbrJMpuNzjx+ctU6DyQqJxsGaI+5bYrxwnvyWllUj
	 nSn+jRZTKVZ8j6mlN5yLhCCYwy4/KSMSplfRP9gLzqQzpFHfDlQCoTN9Cncx3aJNWpT4T
	 tboxShuyLKladCvuyEJ5/GJUks78vvn7cbHcA2THSh+XgkMpV3oIYPGToTHMCsIe+lJPm
	 yGLXrlWHNQOdoTMva0/kPgzu6+OAFGDzoOrfgmue0HnkFouudQos0B4R51UwA4SjQBJlT
	 XJ46e2dSIaPngZWVw+JOeGl5XCEhU5ZetY9KPDwqVCXsFguS3jZEU3algbcKE/qdwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240892;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=a4peBZR1G4Z51vQuc8gq3OQ2ZT3j154Wtp2C0P5hmJU=;
	b=pdwcNEe0H4Q9FGzd3JwBjJTxh26DpveiRT74r/P2fx2LafpGLe4X0rQTCyhH2wLzyuPu
	 gyYKWfsLzbjOmbjS+tCTfrqe+UJ3d8rHy0TonssKblZyvonUBpcPzrxcR5sNRLY4b6prt
	 80P8Bm698xY16OwcL7m88yPPTLIaq702v6PZxq9vgp4oeGWqKvmmP8JYStvaapqRrFhAV
	 w/q5ZcOTQW9ycf4+kzAOlnz0gMmYBCLsFPxQsJrytI1YnOBo/scRNtYZWeb4I3Il+HzG/
	 oLRqgdXIjlQk9NSbGoEm6+9NI98CnLUSsJy5GAMutc3PzpVgVgD0mdohRUCYOf7hCig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=jDVLIOgb;
	arc=none smtp.remote-ip=57.103.79.93
Received: from outbound.st.icloud.com (st-2005e-snip4-11.eps.apple.com [57.103.79.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A9E606A32D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=jDVLIOgb
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPS id 2C65118007A4;
	Mon, 14 Dec 2026 09:34:49 +0000 (UTC)
X-ICL-RepId: 01a273e7-9f2d-795f-8c0b-e68738be5eff
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1797240891; x=1828776891; bh=a4peBZR1G4Z51vQuc8gq3OQ2ZT3j154Wtp2C0P5hmJU=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=jDVLIOgbuUdgz7USAXi7apnuMdyMHFWO/nIf/rKEG0GfoLmYSnTxBWXzVFaM82cU20CweQNDQidFAyNpmDot7lMmUir3SPVqKH1rix4J1e7HKXVYP+6EcVgPi0zkOnp3T4A2vVF2lI8I6xJRtmQYUiFgx9ZzPqKz3h4KJZtQ5YOXbzIVnNmIHeThC70YwqtYeQ7wVx3dFIDk9eoOfVJNgvv+f0oskj82XjAIzvsgYkN2DaDMh8AbaisuS/o5hw5hnAM0hPoBtpCKtLq+urVPpeidrNmLn9HO9E1T81AuYYNxKN8cJv6VHH0c2Kkq4xFR+sD3HSVkUcxbgI42aPs4xQ==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPSA id BF3B518001DA;
	Mon, 14 Dec 2026 09:34:46 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH net-next v7 2/2] selftests: net: pmtu: Add IPv6 multipath tests
Date: Mon, 14 Dec 2026 12:34:28 +0300
Message-ID: <20261214093428.38906-3-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214093428.38906-1-deliran@verdict.gg>
References: <20261214093428.38906-1-deliran@verdict.gg>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX+DvAukPSbu1R
 0e4RAkwKco2v2liz3J/zSOb7+DLzioLUbvPM6rA+9lPWs4DlAYb3x9DRV3JdWw3EhyIy//YoTf1
 j0gIvFnHktMJ5kHRDjclCYa3JGio66mSX30+ARHrrklNctIoKpEcHOtDdr4eLuQIxDgc0ZWgiMh
 ziFqjy0UloV7lakNcjbrzj1AGD+W5rAQrS9BJYV7afvhRpCSZR6Q4VB1SmpLrvcumndCFpn3snO
 tQ5hIGS8wVYuRV3HSL70/8vYWexKcTrIsOpGyyts5XvKd/CWRoM7yYXlGjJ/52m1zGQQJqPQLNn
 J36DgVhCOs3vcEfamkrxBtGjF1o8LpMtQkc09nmOg3erpAzfXwwDP/wu1uYwYs=
X-Proofpoint-GUID: TXyE2kghkF38GeJtJcjdGzhu3gcjFNiD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXx6Uf87ABAJ/3
 lULz6E3P77hUpZEXKchNwI7QXorhCqEhcevWj3zPPqRpSIWz7VBPfgDQwNGHBhoc8XNmY5oojIe
 8jlCvRpCYDXKz6NAbM+rPdyHg57q/9Y=
X-Authority-Info-Out: v=2.4 cv=F6nC5ahN c=1 sm=1 tr=0 ts=6b1fb839
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=EmTZQha9bAnfYDchpHGQ:22 a=E8YXmJpeDLvvPdLe3XAA:9
X-Proofpoint-ORIG-GUID: TXyE2kghkF38GeJtJcjdGzhu3gcjFNiD
X-JNJ: AAAAAAABnteiZ+sLBJKyvfbpAbZP3I4PjizLd4OWtkZ/ofG2RSxtVU9fYsyMdXiHFWisem
 KCzluRMtdx3E+5BjVoH0ZFBwCxfD5seyMSO126JhJyLavLehFNxx+EIBv4v3fMp4yr6TsZ
 pJw8EAMfq6InjNF8jEhx+UmzRTQzXIzH2Vx9BDP5YaTfAFx5PtN7VsK/8aqffVHa6L/Qch
 v63AFWZkfZ0zVZbYKfncPZ316TkeZXfEjO7hWVZWN2K/Ksda4wc4f63aUEN4n66nVJMQjo
 t7U9i6MkBhLLtHQhVYGNpbFOCku+SU5W9q8c7or0m9MAPHmzSXI0SAg5g4RogY0Axan4Ta
 iQ4YTrZGQdO+cHUI7NddDYUCV10nDA++C//EksFNglDY6QgExj3wj4V+AJzOpGQBdM4kDi
 fYavb6cfSVU61Ed6UzSJglsr4R5RNLD+dSLMJ04dAqlY2QlRL68fp3KWvPBE9YlAIOS60T
 RYfaQyGckV5uBF4oqR+FrTsZ0N5quKiK2qeDlIp6tLUaQZFuX23B88UofcL77T64C52q8Z
 oFBEouMvyxi/eogKNC/zcxVYI+3TuIHmuU/FklCj+NdDgj17v/RRibTxoOK/8hevH3ee70
 L2l0LY0EivMCnzT2jvNncOQaPP82+800PXz1t7Qi1mod0XFojOipWCJQhbloV1cIPGjoQx
 boZ06DkqWtSguHzxcUKR8vxfeY7zPOVE/6/oxYFBb0ceyXuUkvintN+gTzp869N7mwTkp2
 fdqPXj3D3eBelCAT5/JeVOAKacX/jNGA8nIgL0Spe7M8MZm7FoTPlRdVmwcMpTBAN4+E/4
 O0Fshk+y1aO/CPIv1+tA+RVYsko=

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
 tools/testing/selftests/net/pmtu.sh | 217 ++++++++++++++++++++--------
 1 file changed, 160 insertions(+), 57 deletions(-)

diff --git a/tools/testing/selftests/net/pmtu.sh b/tools/testing/selftests/net/pmtu.sh
index a5d602a453c9..fe55605b4362 100755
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
@@ -1003,38 +1014,65 @@ setup_ovs_bridge() {
 }
 
 setup_multipath_new() {
-	# Set up host A with multipath routes to host B host4_b_addr
-	run_cmd ${ns_a} ip addr add ${host4_a_addr} dev lo
-	run_cmd ${ns_a} ip nexthop add id 401 via ${prefix4}.${a_r1}.2 dev veth_A-R1
-	run_cmd ${ns_a} ip nexthop add id 402 via ${prefix4}.${a_r2}.2 dev veth_A-R2
-	run_cmd ${ns_a} ip nexthop add id 403 group 401/402
-	run_cmd ${ns_a} ip route add ${host4_b_addr} src ${host4_a_addr} nhid 403
+	# Multipath route from host A to host B
+	run_cmd ${ns_a} ip nexthop add id ${family}01 via ${nh_a_r1} dev veth_A-R1
+	run_cmd ${ns_a} ip nexthop add id ${family}02 via ${nh_a_r2} dev veth_A-R2
+	run_cmd ${ns_a} ip nexthop add id ${family}03 group ${family}01/${family}02
+	run_cmd ${ns_a} ip route add ${host_b_addr} src ${host_a_addr} nhid ${family}03
 
-	# Set up host B with multipath routes to host A host4_a_addr
-	run_cmd ${ns_b} ip addr add ${host4_b_addr} dev lo
-	run_cmd ${ns_b} ip nexthop add id 401 via ${prefix4}.${b_r1}.2 dev veth_B-R1
-	run_cmd ${ns_b} ip nexthop add id 402 via ${prefix4}.${b_r2}.2 dev veth_B-R2
-	run_cmd ${ns_b} ip nexthop add id 403 group 401/402
-	run_cmd ${ns_b} ip route add ${host4_a_addr} src ${host4_b_addr} nhid 403
+	# Multipath route from host B to host A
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
+	# Multipath route from host A to host B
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
+	# Multipath route from host B to host A
+	run_cmd ${ns_b} ip route add ${host_a_addr} \
+			src ${host_b_addr} \
+			nexthop via ${nh_b_r1} weight 1 \
+			nexthop via ${nh_b_r2} weight 1
 }
 
 setup_multipath() {
+	family="$1"
+
+	if [ ${family} -eq 4 ]; then
+		host_a_addr=${host4_a_addr}
+		host_b_addr=${host4_b_addr}
+		nodad=""
+		nh_a_r1=${prefix4}.${a_r1}.2
+		nh_a_r2=${prefix4}.${a_r2}.2
+		nh_b_r1=${prefix4}.${b_r1}.2
+		nh_b_r2=${prefix4}.${b_r2}.2
+		nh_r1_a=${prefix4}.${a_r1}.1
+		nh_r1_b=${prefix4}.${b_r1}.1
+		nh_r2_a=${prefix4}.${a_r2}.1
+		nh_r2_b=${prefix4}.${b_r2}.1
+	else
+		host_a_addr=${host6_a_addr}
+		host_b_addr=${host6_b_addr}
+		nodad="nodad"
+		nh_a_r1=${prefix6}:${a_r1}::2
+		nh_a_r2=${prefix6}:${a_r2}::2
+		nh_b_r1=${prefix6}:${b_r1}::2
+		nh_b_r2=${prefix6}:${b_r2}::2
+		nh_r1_a=${prefix6}:${a_r1}::1
+		nh_r1_b=${prefix6}:${b_r1}::1
+		nh_r2_a=${prefix6}:${a_r2}::1
+		nh_r2_b=${prefix6}:${b_r2}::1
+	fi
+
+	run_cmd ${ns_a} ip addr add ${host_a_addr} dev lo ${nodad}
+	run_cmd ${ns_b} ip addr add ${host_b_addr} dev lo ${nodad}
+
 	if [ "$USE_NH" = "yes" ]; then
 		setup_multipath_new
 	else
@@ -1042,10 +1080,21 @@ setup_multipath() {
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
@@ -2386,8 +2435,18 @@ test_pmtu_ipv6_route_change() {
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
@@ -2406,44 +2465,69 @@ test_pmtu_ipv4_mp_exceptions() {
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
@@ -2456,29 +2540,48 @@ test_pmtu_ipv4_mp_asym_exceptions() {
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

