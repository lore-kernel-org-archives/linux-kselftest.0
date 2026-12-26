Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326891;
	b=XUa3PZNFvqZhwCfNjEofHfMEM6mAAH/J+xIp8DUbqNpznWZs7Qt6JE/gRkeUpR9GJ2no
	 llmdYq+cTX5dxoOaLnCX46zlJMl9u/fEgxA6cB0e7zZopS4XeR85N3CCGr8zEYGhJO+M8
	 tHwXLM1txNPceLgtEnxYmCa9CI9/hBxwEcltG2gdOwoBIAKVt2VZ83jhBD2m47BVfuB2p
	 +1QsT0bCT2X09BXYvR262gNzsri4IoHG3F1PLMWtUPpHia2yq5cTGj6LTVmF9fVDsiEaq
	 BCmy+okHKywD8w1W9QbDIgvV0Sqmw6stxPxtpP0AiwSllpy81t38ME0Ni3AdA5C/aDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOTHuErgyv7GZRY6cRSnijGrvLyqG9SBcpcWVsxBN/s=;
	b=Xu+u2SaUkYaS6B6FH1b6gzB1kO1qCCwLRAmZp1AVO3DthjNJAQuFp4HSjEGEItX+4E3l
	 LLjUT9uNMvaxrOztSBco+5jFgKAM/8a3grXdSY8hEpGE7aBBiEuof/KrK7BEUr7szuvVM
	 jNdalqlYDDrQs2GbNRmzm06Dy5hi0VwfZR+r9HsOmxO8fyvDshxQTk4byDEs09VEq565U
	 azFeYfHrmd3uaO/v39152V/vrATGSSXpv5V+u0sq62Y1wLa2RxQEtfWhOqU1FE/yYjxmi
	 T1Oc631aQXwRRlFT50D6S3dwOA5sAELmab9qxNCkTPRfTcfHPx3OD5AyB5WKMsqPHxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKdIq9JZ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528BF606A696
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 23:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528BF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKdIq9JZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7085535eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326889; x=1798931689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOTHuErgyv7GZRY6cRSnijGrvLyqG9SBcpcWVsxBN/s=;
        b=tKdIq9JZApOUHqYN5JJDsfh1hRl2DSLKWgXpUiZCaBiR7ld6Qy+Ihp1Q6ZgANbzb0Q
         Z+n//GHkvWG7zvOMTMPnL/UStSopYwtEQFSj+LzRn41m3tao2ZPV/Iof/xgdBnZ0002p
         SzQ5KEMyAAQFXZfasCsk2rRkbp1u0R42OW177TUIzkTPBsbXVPKbGKz7g7ioDRwxAJ8u
         JKzU2GFgNgwQsBeXuLyqwjY/11qJQCOM8UrQi0XKpAlX+LTLqQknyeupyO1vMyMI2ikQ
         TDGHakUqqZSKG48Nkxg1u14i2aKlP47SCzkBV/P+AIpAyT+ncbeaq+tYvbTEU5kLUVvv
         tDvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326889; x=1798931689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOTHuErgyv7GZRY6cRSnijGrvLyqG9SBcpcWVsxBN/s=;
        b=HQbiFQsJteOyQVT3TCDVTNV3Vw3os+E9Mw17DDhrQ3DZjNI29w2FU7d2l4mISRGvrp
         5/Vi4YBN/IrKSw+F3Yn4vlZwfMReC7L3l/Lsm6q2MLsR2hs9AIXiEkgc6r3mSsY7Jc/a
         lD6GgPYiX9gvWx/dbQ6lp1+oHcYd6/4qsMtXiadQTtoVYeJpqlcck52kt2yKzEcAv5Yd
         +OHmRxsNDGV72kzFUFXkb9oV960MQNSBoX4IVYePQgVB3Uqt1vvGMHosIag0CxHqNL/+
         /mF77YSgISic0RUS9Du+2ydYlF+dWmCwdKWEsZvIrQdF4UrIsBNE9ZwuS8nR+s7gsTDE
         UxEQ==
X-Forwarded-Encrypted: i=1; AL+hErHVMfek1V4+0ySuttI2UjZWGxjPouTWdJJe+FbydhXS2kjfrcE8ecxPxFtQyQ0GaYT76STRqbPmxS9OTMGalVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3lrCw1P3tCX4yxzJCWw0t5AkFFJ9oy5Gi8Yv1ssZzcGBqFfrI
	k4/PwLtRycA5bOv3grUgY9wuZjOB3M5wwjBc9a7CBtjRZR21EOd9/ufA
X-Gm-Gg: AZFdTZc2gArT2yrINLMdtnOx/SpAVk2wA5TV5P9oEoablJqgKQhGOELaGMotwwf9xJo
	wplLMN1nUH6CzySu8xDsiNLMJZ3YjQO9Hh/D1VsGQQhd5unJJcXYwnnYOkV+SrUS2E5dy4Rdjf+
	IZiAVHhQo0nmUN5AJDl3nT9gB3qSCaFRiXDAmkoGKR4nES/VuXRA0rOk33QrBlBZk+9HDnkBRP8
	78GmIS0ByHB9locwIDcfr2kFusxmRRFtENRujT4awYpXbcsTECHQ1AVqt+OMdhzQDW3iu5wgxSX
	wlDiQMlB52jLM7Rraa+azdyP+0hYX4L2GCf2CxsYI7rAOLWa5SzJv+XueGpZ0LNR/He/eyQGMq9
	UR2sfgcMmhYMw68TH2M2K3TYtEkdFstL68A2HaWu2yVRXFLSw1l2ytafYLJrv1yYDVUkbXZBZui
	k0C8hE8/59Hb3tVjF2/fVHZS80PbjJU4jfCRHwJgh11F8po/xtL8EkKO3mDNCD7+4c2w1UZA/f8
	VKtFJCzVhl14kg67rxCqOj3aNfgEX9yPcsR9lBHfo1hCXpPLwV4T2YBVYT/ZqgRpGf2yAJCSZF3
	pVZ1BSEMdCBL7GefI389SD+YwjsLPA4+yz1yDcX1JUkHaTjRGypZk5iNLUsIRyIlEhJuTXuqkb6
	EpVzYPxOdsCqcE5m8F1d2wb76mHEgyLOYI7ZVUDAAUG1goFLTVEDtUFAY1w5VI5ku6kUUupXiWW
	26iw==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr22496633eec.25.1798326889363;
        Sat, 26 Dec 2026 15:14:49 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:48 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 09/10] selftests: net: sctp: test RTT measurement after the timed chunk is abandoned
Date: Sat, 26 Dec 2026 15:14:36 -0800
Message-ID: <20261226231437.304988-10-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226231437.304988-1-austin.linux@gmail.com>
References: <20261226231437.304988-1-austin.linux@gmail.com>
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

Add cases to sctp_ifwdtsn in which PR-SCTP abandons the chunk the
client is timing for RTT: a short message whose lifetime runs out
while all of it is in flight, acked by the server's delayed SACK only
afterwards.  The link delay then goes from 50 ms to 150 ms each way,
and after eight more round trips the client's smoothed RTT has to have
risen to at least 1.5 times its old value.  If the abandoned chunk is
still taken to be timed, no later chunk is, and the RTT and RTO stay
where they were.  SCTP_GET_PEER_ADDR_INFO reports the smoothed RTT in
jiffies, not in milliseconds, so the test only compares it with itself.

rtt_abandon runs this with I-DATA and rtt_abandon_data with DATA.

rtt_abandon_t3 has nft drop the message instead, so that T3-rtx finds
it expired, and rtt_abandon_prio drops it and sends a message of higher
priority that doesn't fit in the send buffer with it, so that it is
pruned.

All four run with an RTO.Min of 1 s, above the new round trip, so that
no ping is retransmitted and each gives an RTT sample.  All but
rtt_abandon_prio skip if the message expires before any of it is sent,
as then no chunk of it was timed.  The message rtt_abandon_prio prunes
has no lifetime.

Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 106 +++++++++++++++++++-
 tools/testing/selftests/net/sctp_ifwdtsn.sh |  36 +++++++
 2 files changed, 139 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
index bb9a01d8fc1f..a14ae13ea699 100644
--- a/tools/testing/selftests/net/sctp_ifwdtsn.c
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.c
@@ -25,6 +25,9 @@
  * the RTO, so T3-rtx fires while the first fragments are on their way, and
  * the message expires when T3-rtx finds it or on the retransmit queue.
  *
+ * The rtt_abandon tests abandon the chunk the client is timing for RTT,
+ * raise the link delay, and check that the client measures the new RTT.
+ *
  * The reset_skip tests abandon an unordered message on stream 1, reset the
  * streams or the association, and send a new unordered message on stream
  * 1, which takes the abandoned message's MID again.
@@ -68,6 +71,10 @@
 #define MARKER		"marker"
 #define UO_MARKER	"uo-marker"
 #define WARMUP		"warmup"
+#define RTT_PINGS	8	/* RTT samples taken after the delay change */
+#define RTT_DELAY	"150ms"	/* each way, up from 50ms */
+#define RTT_RTO		1000	/* ms, above the new RTT, so no ping is resent */
+#define RTT_PRIO_LEN	20000	/* half the send buffer in rtt_abandon_prio */
 #define PD_LEN		20000	/* message in partial delivery on stream 1 */
 #define UNSENT_LEN	20000	/* unsent_tail message: 20 fragments */
 /* unsent_tail_long message: more fragments than the 4096 TSN map */
@@ -108,6 +115,7 @@ struct test {
 	int rto;		/* RTO.Initial and RTO.Min, and twice that
 				 * RTO.Max, if not the defaults
 				 */
+	int rtt_abandon;	/* abandon the chunk timed for RTT, see below */
 };
 
 /* How the unsent_tail message is abandoned. */
@@ -125,6 +133,13 @@ enum {
 	SKIP_ASSOC_SRV,		/* the server resets the association */
 };
 
+/* Where the chunk timed for RTT is abandoned. */
+enum {
+	RTT_SACK = 1,	/* the SACK acking it finds it expired */
+	RTT_T3,		/* T3-rtx finds it expired */
+	RTT_PRIO,	/* pruned for a message of higher priority */
+};
+
 static const struct test tests[] = {
 	{ .name = "ordered", .small_len = 3000 },
 	{ .name = "unordered", .big_uo = true, .small_len = 3000 },
@@ -172,6 +187,11 @@ static const struct test tests[] = {
 	{ .name = "unsent_tail_rtxq_data", .small_len = UNSENT_LEN,
 	  .uo_marker = true, .unsent_tail = TAIL_RTXQ, .no_intl = true,
 	  .ttl = UNSENT_RTXQ_TTL, .rto = UNSENT_RTX_RTO },
+	{ .name = "rtt_abandon", .rtt_abandon = RTT_SACK, .rto = RTT_RTO },
+	{ .name = "rtt_abandon_data", .rtt_abandon = RTT_SACK, .no_intl = true,
+	  .rto = RTT_RTO },
+	{ .name = "rtt_abandon_t3", .rtt_abandon = RTT_T3, .rto = RTT_RTO },
+	{ .name = "rtt_abandon_prio", .rtt_abandon = RTT_PRIO, .rto = RTT_RTO },
 };
 
 static const struct test *t;
@@ -748,6 +768,79 @@ static bool set_delay(const char *netns, const char *delay)
 	return false;
 }
 
+/* The client's smoothed RTT to the server, in jiffies. */
+static int client_srtt(int fd)
+{
+	struct sctp_paddrinfo pi = {};
+	socklen_t len = sizeof(pi);
+	struct sockaddr_in *sin = (struct sockaddr_in *)&pi.spinfo_address;
+
+	sin->sin_family = AF_INET;
+	sin->sin_port = htons(SRV_PORT);
+	inet_pton(AF_INET, SRV_ADDR, &sin->sin_addr);
+	if (getsockopt(fd, SOL_SCTP, SCTP_GET_PEER_ADDR_INFO, &pi, &len) < 0)
+		die("SCTP_GET_PEER_ADDR_INFO");
+	return pi.spinfo_srtt;
+}
+
+/* After the chunk being timed is abandoned, the client has to time later
+ * chunks and pick up the higher RTT.
+ */
+static int test_rtt_abandon(int cfd, const char *netns,
+			    const unsigned char *small)
+{
+	int i, srtt, new_srtt, policy = SCTP_PR_SCTP_TTL;
+
+	switch (t->rtt_abandon) {
+	case RTT_SACK:	/* acked only after the lifetime runs out */
+	case RTT_T3:	/* nft drops it, so no SACK comes before T3-rtx */
+		send_msg(cfd, 1, false, small, 3 * MAXSEG, SCTP_PR_SCTP_TTL);
+		break;
+	case RTT_PRIO:
+		/* nft drops the first, and the second doesn't fit in the
+		 * send buffer with it.
+		 */
+		policy = SCTP_PR_SCTP_PRIO;
+		send_msg(cfd, 1, false, small, RTT_PRIO_LEN, policy);
+		send_msg(cfd, 0, false, small, RTT_PRIO_LEN, policy);
+		break;
+	}
+	if (!wait_abandoned_policy(cfd, 1, policy, true) ||
+	    !wait_acked(cfd)) {
+		printf("client: message was not abandoned\n");
+		return KSFT_FAIL;
+	}
+	/* Only a chunk that was sent can have been timed.  A message with
+	 * a lifetime can expire first; the prioritized one can't.
+	 */
+	if (!wait_abandoned_policy(cfd, 1, policy, false)) {
+		printf("client: message was abandoned before it was sent\n");
+		return t->rtt_abandon == RTT_PRIO ? KSFT_FAIL : KSFT_SKIP;
+	}
+	srtt = client_srtt(cfd);
+	if (!set_delay(netns, RTT_DELAY))
+		return KSFT_FAIL;
+	for (i = 0; i < RTT_PINGS; i++) {
+		send_msg(cfd, 0, false, MARKER, sizeof(MARKER), 0);
+		if (!wait_acked(cfd)) {
+			printf("client: data not acked\n");
+			return KSFT_FAIL;
+		}
+	}
+	/* spinfo_srtt is in jiffies, so compare it with itself: the new
+	 * round trip is three times the old, and the pings take the SRTT
+	 * to about twice its old value, as little as exactly twice at
+	 * HZ=100 after rounding, so check for 1.5 times.
+	 */
+	new_srtt = client_srtt(cfd);
+	printf("srtt %d before the delay change, %d after\n", srtt, new_srtt);
+	if (new_srtt <= srtt || 2 * new_srtt < 3 * srtt) {
+		printf("client did not measure the new RTT\n");
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
+
 static int client_socket(const char *netns)
 {
 	int self, other, fd;
@@ -801,7 +894,7 @@ int main(int argc, char **argv)
 		       sizeof(t->pd_point), "SCTP_PARTIAL_DELIVERY_POINT");
 		subscribe(lfd, SCTP_PARTIAL_DELIVERY_EVENT);
 	}
-	if (t->unsent_tail) {
+	if (t->unsent_tail || t->rtt_abandon) {
 		/* One SACK for the first flight, so that none of it is still
 		 * in flight when the message is abandoned.
 		 */
@@ -820,8 +913,8 @@ int main(int argc, char **argv)
 	cfd = client_socket(argv[1]);
 	if (t->unsent_tail)
 		subscribe(cfd, SCTP_SEND_FAILED_EVENT);
-	if (t->unsent_tail == TAIL_PRIO) {
-		i = UNSENT_PRIO_BUF;
+	if (t->rtt_abandon == RTT_PRIO || t->unsent_tail == TAIL_PRIO) {
+		i = t->unsent_tail ? UNSENT_PRIO_BUF : RTT_PRIO_LEN;
 		if (setsockopt(cfd, SOL_SOCKET, SO_SNDBUFFORCE, &i, sizeof(i)))
 			die("SO_SNDBUFFORCE");
 	}
@@ -929,6 +1022,13 @@ int main(int argc, char **argv)
 			printf("client: messages were not abandoned\n");
 			return KSFT_FAIL;
 		}
+	} else if (t->rtt_abandon) {
+		send_msg(cfd, 0, false, WARMUP, sizeof(WARMUP), 0);
+		if (!wait_acked(cfd)) {
+			printf("client: warmup not acked\n");
+			return KSFT_FAIL;
+		}
+		return test_rtt_abandon(cfd, argv[1], small);
 	} else if (t->unsent_tail) {
 		int policy = SCTP_PR_SCTP_TTL;
 
diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.sh b/tools/testing/selftests/net/sctp_ifwdtsn.sh
index bffe3d1abf74..51f42660a3ca 100755
--- a/tools/testing/selftests/net/sctp_ifwdtsn.sh
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.sh
@@ -39,6 +39,10 @@ ALL_TESTS="
 	test_unsent_tail_t3_data
 	test_unsent_tail_rtxq
 	test_unsent_tail_rtxq_data
+	test_rtt_abandon
+	test_rtt_abandon_data
+	test_rtt_abandon_t3
+	test_rtt_abandon_prio
 "
 
 # nft matches on the first chunk of a packet: chunk type at byte 12 of the
@@ -339,6 +343,38 @@ test_unsent_tail_rtxq_data()
 		"message expired on the retransmit queue is skipped (DATA)"
 }
 
+# A PR-SCTP message is abandoned while the client is timing one of its
+# chunks for RTT. The client must time later chunks, and pick up the
+# higher RTT after the link delay goes up.
+test_rtt_abandon()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon \
+		"RTT is measured after the timed chunk is abandoned"
+}
+
+test_rtt_abandon_data()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon_data \
+		"RTT is measured after the timed chunk is abandoned (DATA)"
+}
+
+# The same, with nft dropping the message so that T3-rtx abandons it.
+test_rtt_abandon_t3()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon_t3 \
+		"RTT is measured after T3-rtx abandons the timed chunk" \
+		"$NFT_SCTP $NFT_CHUNK_IDATA $NFT_SID1 drop"
+}
+
+# The same, with the message pruned for one of higher priority when the
+# send buffer is full.
+test_rtt_abandon_prio()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon_prio \
+		"RTT is measured after the timed chunk is pruned" \
+		"$NFT_SCTP $NFT_CHUNK_IDATA $NFT_SID1 drop"
+}
+
 require_command nft
 require_command tc
 modprobe -q sctp
-- 
2.47.3

