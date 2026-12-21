Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812158;
	b=n/0559B3q8maECd0EE3aTU7FocbtxV+7aCCM181Mr4ZzPFkU2LbuE8WScKYPqUqrx1+t
	 pOr4aEyezgmwWmz3bVG7jR6E0uz6lH+odAw60BiA+r2lUVeSDdyYXSMeLbeoaARjcVxPC
	 HVbNdGObi3N/yUs7YsOOub7TPkkeLJ4LFubSlaPHc8/K3xtC63YbCOHs0lGgxAmTPUHZL
	 eN+dT+yowpfLs/bdIVs21V2C23XaR6js16xO243etG2jDIJZkeP4DvK/CseaW9R3XVrI2
	 +F8QGBtvr8gE4jCCPYyKAZLhdH6GljgkXi88RQWD/nIL3JhjHvEt/S8NttdtGO7HBvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
	b=QB9yJeVQsTIjNFIYoa8i0JRfnnL+cE2esNk95UkiLxjHqugloskYbG7LqMep6g4dt6To
	 LgiY784XseSvDp6fYlUV7fW+Xk9XUQkUOV+LwpDRq0ikZldNEaOD0EebF7qZ+vPWkVbCl
	 GbIz5EWwDVzGCOS1X1/S9F4YkUp2IqBVECNhMgWMS0MjjrCJUyrrmzR1pI3+vMc5kcLuq
	 JKz2+pZdACj+kO+TQr21jmcEtXj2Krbf1vVrj9h0XuJnfQ3tYr8R+bNX16riWQSRj2PnR
	 7dC0HHW0psafopAXRTviq4Y89h1VzcdO4MYZ5LNyW20c2CVEMeTNd9miOeeROjtIqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVHAiCs;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BFB606A335
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 00:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BFB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVHAiCs
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3023435c88.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812157; x=1798416957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
        b=yMVHAiCsP9pqx7cBNQbZqHJeFd3EGMU5mcvZ5u7U8N5D4vcB05QlxNrkkZlmqWVZBk
         P2t9wAe5nXdKiTePDXyXFg5X0s+2s+yjO8Csbdk9mzVKCJ5e//tVUZbYgND+ROvXiWCJ
         Sr2aD5mJG+h4hM+r3eMvclV+51VIMCHUQOShjHj13ew6+B/2jGMPQatIRUp63cw/AtLd
         82JifetZ2MR3ZC0ZRgSXr8hJwEQAwBkHcYnStnBNW7e5yJ2yGOLB+BBGeicjqBh1YvJ9
         NWayplthvxqOdfPXnUfUBrK67hZroMWdHR8sHmnhHF2ATcAYhM3tOE0Gvy3qX8gM3AkI
         gLWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812157; x=1798416957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
        b=m9ZDMSnQsHH6lxsjD3A0hVUUMaQ/VbzFbnr6P1f6Q7OOi8yb3v74hDp/wUZ2NtvNRn
         XbrMbx2Dd92ospZMdFKVGcwCAb0XmIOY36HHkHr8QBRFYpcX1DevOiaJhV4S2NtYZfuy
         d6SdWPS4bL8eA3fgnOxahzRI8s+3grV8L3xQKr787er0bHHdd/DXdIKNydq2Fb+SggQv
         GBkgqfpQhwunc5HrRaREJ/3vnSfPMqfZ+uI5+4VTvLWcYEpgxxln4q6AwtwgzZ7eosX8
         6Zj1fqMjCj3CVr3vd6PgUZUkjbX/nsWNNzit/lCM0Sc3oI92l1UGE0GccrZvCfqfuRNn
         rPbg==
X-Forwarded-Encrypted: i=1; AL+hErG4ZuZY+iCItccuFTzQF5RsOHVq/YmqFRTkcOMuP5mA26PUqmlhR+YLICiGCKV5WZUhGwnYNRNTDkgCn/KsRJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYaLJkzDa0xBQQhRGzN13JUTGOak0lPvlgM//hfpKO2wi8xrq6
	zac7+36fXC2VCeeco7r/MKf2Oa/d7nWxVSDGPkeHLBuEt3ll430QVeyF
X-Gm-Gg: AZFdTZc3sEKVuO7LdUq6GwwJ5n1y85VHT2NBdfjqrZNuESnzyPUhruJu50wwSgb9D4M
	LHIXwQXTRNLKv5FV4601HvPHo//4y4SvbvrOoPvDmvO3EqiltNeNES+LRzAb1p6Rc9Y3493SdF7
	xcjhK1mCBSg3w34qcnn7OTo6V5SesfGTny6g8atUvoW9CBbFHGnJEQha/L736YHq5NTuL5GkPQS
	R8E2kBB5co8L9iAP2DI7nKWjPYyMs8Jqaewtpp5rqh8wc0rRW7Nlq68QkThvqygMH30PUNb6pcz
	WjCe/CPO/Rn8iKMnkzs+O5PAMzkvFFsKIOHEf1oeS8rXJjKb9HisVQHFcgWCtmSYtm4+FrB+WwH
	oCusi94BVASt47w73/rEl0AmH6JWXBIIIj5sRrJLRfCgPU++lgarxCOLjFntA4WHCKAZ//w9mEM
	tUtoAlEc+8Et13IUBOGG4g8kSH/8b7VjYSDvRK3m3E5J0QpxljzxBkwy5aubr4165AlCQg7yN/d
	TS4r7LljKXoKNKTJb4LOiUUuN1GBufrXsF/0r4a/MA4iOixbGNwcQW+tjRD6U4N+oyhwFvpsMXv
	lnAIpJBnnKra1Y3qgmwbmpxrnsaMMa6RcrdDjMVd78J0RXJcgW0xWOnNHgaupC/AEd8w5RktSrU
	jDceV6J+09hQHLXDoLOaL//4rzQAUiuPD0J2wVG/ZAcN0KW03vN8YlR9vwWzyfDVsxnK4a7ccsn
	Zz1g==
X-Received: by 2002:a05:7022:b182:10b0:1c5:6023:770d with SMTP id a92af1059eb24-1c560420172mr1314271c88.3.1797812156779;
        Sun, 20 Dec 2026 16:15:56 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:56 -0800 (PST)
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
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 2/9] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sun, 20 Dec 2026 16:15:44 -0800
Message-ID: <20261221001551.3139473-3-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221001551.3139473-1-austin.linux@gmail.com>
References: <20261221001551.3139473-1-austin.linux@gmail.com>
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

A transport times one DATA chunk at a time for RTT: rto_pending says a
measurement is running and the chunk carries rtt_in_progress.  The
measurement ends when that chunk is acked, or is cleared when the chunk is
retransmitted.  If PR-SCTP abandons the chunk instead, neither happens:
it's never acked, so rto_pending stays set and no later chunk is timed.

RTT sampling from data then stops on that transport, so RTO stays where it
was, including after a T3-rtx doubled it.  Heartbeats are deferred while
data is flowing, so on a busy association nothing clears it.  RFC 9260
6.3.1 C4 requires a new measurement each round trip while data is in
flight.

Clear the measurement wherever a timed chunk can be abandoned, the same
way the retransmit path does.  Only a chunk's first transmission is
timed, while it is on its transport's transmitted list.  It can leave
that list abandoned in three places: when a SACK finds it expired
(sctp_check_transmitted()), when T3-rtx or fast retransmit does
(sctp_retransmit_mark()), and when it is pruned to make room in the
send buffer (sctp_prsctp_prune_sent()).  __sctp_outq_flush_rtx() also
abandons chunks, but only from the retransmit queue, and
sctp_retransmit_mark() has already cleared the measurement for those.

Found on an ARM64 board while testing an RTO.Min of 20 ms for our
userspace SCTP message bridge application, with 1% loss added by netem
and PR-SCTP messages sharing the association with a reliable stream.
One run's worst message latency was 674 ms, with the RTO backed off
from 20 ms to 640 ms by T3-rtx.  Traces showed RTT sampling stopping
early on the association in 11 of 18 runs, and in none of 28 with this
patch.

The rtt_abandon cases added to sctp_ifwdtsn.sh later in this series
reproduce this on an unmodified net/main.  After the timed chunk is
abandoned, the link's round trip goes from 100 ms to 300 ms.  Without
this patch, the smoothed RTT stays at 100 ms.  With it, it reaches about
225 ms, in 10 of 10 runs each.  There is a case for each of the three
places, and each fails with only its own call taken out.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/outqueue.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 2bb803a83c8f..187aa77c7d35 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -394,6 +394,16 @@ static int sctp_outq_abandon_unsent(struct sctp_outq *q,
 	return n;
 }
 
+/* An abandoned chunk never gets acked, so it can't finish an RTT measurement. */
+static void sctp_chunk_stop_rtt(struct sctp_chunk *chunk)
+{
+	if (chunk->rtt_in_progress) {
+		chunk->rtt_in_progress = 0;
+		if (chunk->transport)
+			chunk->transport->rto_pending = 0;
+	}
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -410,6 +420,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 			continue;
 
 		chk->msg->abandoned = 1;
+		sctp_chunk_stop_rtt(chk);
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
@@ -521,6 +532,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 
 		/* If the chunk is abandoned, move it to abandoned list. */
 		if (sctp_chunk_abandoned(chunk)) {
+			sctp_chunk_stop_rtt(chunk);
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
@@ -1523,6 +1535,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				    transmitted_list);
 
 		if (sctp_chunk_abandoned(tchunk)) {
+			sctp_chunk_stop_rtt(tchunk);
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, tchunk->msg, NULL);
-- 
2.47.3

