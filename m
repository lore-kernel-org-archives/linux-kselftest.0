Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711358;
	b=KR/Z7NzY905rw/o2GKGIqG4XCljo2X7D4eW2XGoxxjnqwJgrxTwqL9NZBtsMo4QeH/bm
	 BnPOWumIvzXurzIM4JXRmCHzqYuh1ZgzjhYSo39HMW+95VJtxNdW6SkVdXRA5Bb1Uyvak
	 /4mZo4b6oHmArCNwwHv3Ono6MFPNQLZga3dRQeutoWistr9DjI4+gSB4n48aZG3RTtxZ3
	 zroPPe6iOp16afXw7AmaSJvzvspwwAK5Vds/jL/ohRdu8py10J0zeE40wFUd26Oou3gdf
	 iLRjG+Ab3pFvJrAtKJSxsinbgTtbZtJqNWBr0/5FDFMjTVz8nYMSHKjQi7gdmyI4hag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711358;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=N6MeU/kHrPtO6M7F6MrlWUhhzwsC62CTvGkaUFlkQ9g=;
	b=kOguWlPCdy4/sTb6rtHXPlEBHYUKS26R0N8zx3a4CbD+9gMKNl43b2ZwZ0sb41XQoemX
	 7T1SRQbbTQPaJHjbI1sbntTjfUCLG6Jj68OODS0VPasrwkL1UIqKp5FwQVbwktsBo2wA2
	 CtVFavaRVDw4NmQ579ydCxQZ82YzOcbWfW5KYin1WVhTbjtD9HidCFkp+fyHqttvPqbtj
	 nhsEL7IDpjRO/n7jqZqOvT7784nbyXOQzWVI1Zp0ze2k5aoDWnwws1oNeGVWV6VOiy4wp
	 Dzp+PLwi1dSTDqKYqUw1ISAfuUqiQzmDuFWPIuBFqnf3jU2bp1z43sJPM/GTZXBnHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=q7cYkjdM;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85F8606A31F;
	Thu, 31 Dec 2026 10:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=q7cYkjdM
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D355EE36B9;
	Thu, 31 Dec 2026 09:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798710808;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=N6MeU/kHrPtO6M7F6MrlWUhhzwsC62CTvGkaUFlkQ9g=;
	b=q7cYkjdMLhrIE5Irs/geQdJwDRG5egJTEMtfGsh/TCGC/WvIut1Uxrk42ZENqjEbIy/bdm
	6QX2bliSozkuYsnfttdgSR4BmV56UiOkgkGPKX3rpZbfwU/ZllQCL5oWu9mzrRW7+C0HlO
	Dn/sUusLqHr+uMicxqt0izQM/NV4+51YaAKNZW5607zxiMORE/RUXop2LrI+AmiVL5nU65
	NGVm4zZe2FJzxPXXyAf14yBe8+4viYpf6ayu+uGBZz+egaWprhxlnWK57I4z+27Mv0+gc0
	U5rDmOBDP2JiFzL9E+EJUx7o5xNR4NVdPFxObaFBApkoa+IdpPIEoBQF5HG/FA==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Thu, 31 Dec 2026 06:53:23 -0300
Subject: [PATCH v2] selftests: mptcp: diag: Wait for all listeners
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net>
X-B4-Tracking: v=1; b=H4sIABImNmsC/5WOWw6CMBBFt0L67SgtD9Ev92GIKe0ANVBIpxINY
 e+2uAI/z8zNuXdlhM4gsWuyMoeLITPZAOKQMNVL2yEYHZiJVJRcZCkQDq1H8gQWPYyzVzNoI7v
 HYMijRUegeH5WZcbTQksWRLPD1rz3knv9Y3o1T1Q+mmOikYTQOGlVH0+79RT88dcH7+Q++8KFR
 8dfYxYOHCrNVVrkF1nl1W2UbjDo8BgL6m3bvjo/ff0FAQAA
X-Change-ID: 20261230-selftests-net-mptcp-diag_listeners-c147c63105da
To: Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798710806; l=3898;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=MjQQgO8KEFdpv03RuMdemgVQCEY46wQTphDTMjkO6C0=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QOTMYgY8RVDKRt4xa9O5xZZBYXsXrVxcAbuqrbrakoXTpbqO23XcM7q0rkd9c0ZCUHgIM82QIog
 TL+zsPI5HxQI=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

The "many listener sockets" check starts 100 mptcp_connect servers in the
background and only waits for the last port to listen before counting the
listening sockets. The servers are independent processes, so the earlier
ones are not guaranteed to be listening when the last one is. On a loaded
or low-CPU machine, ss then reports fewer than 100 sockets and both "many
listener sockets" subtests fail, e.g.:

  31 many listener sockets - mptcp      [FAIL] expected 100 found 88
  32 many listener sockets - subflows   [FAIL] expected 100 found 98

Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
replaced a wait for each port with this wait for the last one, since
listing all sockets once per port is slow enough on debug kernels for the
listeners to reach their poll timeout.

The "many msk socket present" check before it starts 100 servers the
same way. A client whose server is not listening yet fails to connect
and exits, so the expected number of msk sockets is never reached.

Instead, in both places, count the listening TCP sockets with one ss
call every 100 ms until all servers are listening, for at most 10
seconds.

The listener failure was reproduced in a VM with a single vCPU and CPU
load, with 2 failures in 10 runs. With the script and three busy loops
pinned to a single CPU, the old check failed 1 of 5 runs and the new one
passed 15 of 15. The msk failure was not observed. With both changes,
10 of 10 runs passed under the same load.

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
Changes in v2:
- Fix also the "many msk socket present" check
- Update commit log
- Link to v1: https://patch.msgid.link/20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net

To: Matthieu Baerts <matttbe@kernel.org>
To: Mat Martineau <martineau@kernel.org>
To: Geliang Tang <geliang@kernel.org>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Willem de Bruijn <willemb@google.com>
To: Simon Horman <horms@kernel.org>
To: Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org
Cc: mptcp@lists.linux.dev
Cc: linux-kselftest@vger.kernel.org
---
 tools/testing/selftests/net/mptcp/diag.sh | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/diag.sh b/tools/testing/selftests/net/mptcp/diag.sh
index 27cbda68144e..de5e6c91e96d 100755
--- a/tools/testing/selftests/net/mptcp/diag.sh
+++ b/tools/testing/selftests/net/mptcp/diag.sh
@@ -92,6 +92,18 @@ chk_listener_nr()
 	__chk_nr "ss -nlHtON $ns | wc -l" "$expected" "$msg - subflows"
 }
 
+# The servers start in the background, wait until all of them are listening.
+wait_listener_nr()
+{
+	local expected=$1
+	local i
+
+	for i in $(seq 100); do
+		[ "$(ss -nlHtON $ns | wc -l)" -ge "$expected" ] && return
+		sleep 0.1
+	done
+}
+
 wait_msk_nr()
 {
 	local condition="grep -c token:"
@@ -409,7 +421,7 @@ for I in $(seq 1 $NR_CLIENTS); do
 				./mptcp_connect -p $((I+10001)) -l -w 20 \
 					-t ${timeout_poll} 0.0.0.0 >/dev/null &
 done
-mptcp_lib_wait_local_port_listen $ns $((NR_CLIENTS + 10001))
+wait_listener_nr $NR_CLIENTS
 
 for I in $(seq 1 $NR_CLIENTS); do
 	echo "b" | \
@@ -433,7 +445,7 @@ for I in $(seq 1 $NR_SERVERS); do
 	ip netns exec $ns ./mptcp_connect -p $((I + 20001)) \
 		-t ${timeout_poll} -l 0.0.0.0 >/dev/null 2>&1 &
 done
-mptcp_lib_wait_local_port_listen $ns $((NR_SERVERS + 20001))
+wait_listener_nr $NR_SERVERS
 
 chk_listener_nr $NR_SERVERS "many listener sockets"
 

---
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
change-id: 20261230-selftests-net-mptcp-diag_listeners-c147c63105da

Best regards,
--  
Ricardo B. Marlière (SUSE) <ricardo@marliere.net>

