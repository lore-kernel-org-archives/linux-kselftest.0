Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196299;
	b=zqWjtpi3q9SvvuasD9hdXz2sOTJl/F7rnngSdE/9Wk7XlVo3pNo27FIgbiGt5eCV0lZr
	 I0duJzhjyW+hf1isgCR3R7rgvzoOD+o+3bOjXDnzp3PFrdbiPqz/dTVO0joMjJtdRuEfG
	 KMUBWhUVRWvG7QGtHvm+M8Dwu30Tv15p2Fw1Qgs1J+5lkaUL5XseQHRArjfRhXJaQsqpT
	 YkJW9KNtP7bjolM+m+MkA4kclHhovvi8iiRwV6ySOUYakolInWEVTFxJu06BRaYeLz9vt
	 sYFHzHrl3XxY1xazIFftlCNdtECNimoATfUxAmgkPgi8KULLYkvx6KPEyOIMbVRYdOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
	b=aPyavjvfoobeuiShUH1iGib7erN771qQYgYlkIauAjUkniEEjXAvYLCxFMx5gH+kxvfa
	 Bar6qRgMWuRi8cZjoqImTGAyvraSOGy13c/nmDzCP6jxQolQAAdtakjMCbv+vWwEmejR/
	 dpJ2a26EK0RlMLV2mi9rIxOlfguwnMyRapSBYpbctL9voMe9ycU7jnnYxlNk9dyvyt2rk
	 ddaTnY4+yfZutx/DRS4SBkhhaQPQUaX1GUDso8znq7uo6KY8UaI6kqJ+HGjd58K77dROj
	 LJmqkwdlYU8laytcaJemJC57R9LWswNcLufbu9+BE7gWmpV95JMun5TzE1hoDj+LvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=takUwiYQ;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D033606A338
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 21:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D033606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=takUwiYQ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4739224c88.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 13:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196299; x=1797801099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
        b=takUwiYQ1TVmT28p69x8zD5U/b3FVlvWM5S0U7AUx2pfmrT0eSeSN9lLMT8gkrBI5F
         txrGVnIVnmzIoHHBmAEigtHVOLlLMNmZfk6sD8WgnqhVTfJRTL19z1Z/qFfeAIEcXNml
         +SNLCwpJ062bC0JdEVrvaOB4dqPDqWcHzUDwUB7ptb62Y5IdEfP1GGl0wf2+FisPk9iZ
         uJea/iNNMNyQ+kGP3EWhQ3xVjkfRhaVPohGv5/1mR1eStU3+tm6O03rETO4ZBqj8DwTh
         Hs8A3YEMYpIBl/NcHMv3ZAk2ESzp3/EvF0GuxSXG7/49IN86udfBTdLyYorAPDuNSbHz
         nQBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196299; x=1797801099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
        b=BdWQTYTb8ZSiJALy8M8LreSFQhadlhnMEOOkN3XlRRpWYjwFhnf/sEhk25YSJ/Nef7
         5auJy4bVpDDle4r8WlBjS89AbfDBKoFKmU1bCdbZJ0vlI+boHFGuL975iOFNrX0Pt2cj
         hj4Zc6GuxiqvmD6KqcJJ/7uGGSNBALTbI67pxsxQbRJApRWCtKD3tgSeTrsEyrVPHpWd
         V+n+hVlKmXB3v0qKPv8h8I8L3rkVObSLW5c7xD33A+ZC+D4D3pGKbEbjstf4umlK4vcn
         ufad80epUxFSjn2GxVxaZRIzQ6ebMpZ174N2fKSmej749RVOdl25Exy0mqGLhxC6IbWV
         RuWg==
X-Forwarded-Encrypted: i=1; AL+hErGshcLslTKu38F3kz3JWgPFkno23hwSFMaAytYSm+rDQ83054rBuL2CHmn8BXbj7zYYpS9I/cL8qLKrDT27cNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNWsgjyhPOStA+sXIEKMu1V3yNx8+aaC5SMsMS6LlT+45UkAUx
	L7xJnwiEc+WBDrr2oGekQHw8go3csZnUFbfGvpYWEyn/3ppX3UWZ7UXq
X-Gm-Gg: AZFdTZfUsJgOYyZSW6OOJ1c1ktjbnpykR6qvupbSOMbuntuH6TnQIDjejvo7Ew8GE8P
	/feC8OtcVplR5kgdlKJa2bYs3+IQeR5hebSd93ahYvlsg2AF7EqM2hoi4pSAWxjBM/e/qK/UjPM
	D9hNFwTa2aywLOf5OWN1zBbOoKzYycSpzhpf+/STA8vPzUhdsJmSSKhvtuX4BM9cEAmHi85zmOB
	edCiOYTH98MALYTMGHc52HDsVeFJWwX4KT6Nnn+xM5kYVPBKRpJJhSSPmUChB5Q61Z9ATZ9Q7iq
	urqrMcSdHfkZztpS2V82H9Byl8uLXUn03zZElRaa7CxH8/+6idlOT4lzShfdQ5wkcrrFfM2ISEB
	lVq6ybLhWg3UZuYH0SxAJjzqtWbckqnNWCoyjSsmg7H8KvJTTKtRIsdmt2ae/WZx9M+pXFnXXHU
	p+R3GsrpVTCepQasIXLXF+nB+TzxmT2Q0BUIirw87jKmchlf5CS7RxO8DuU5Gb1N9mzk+eWyoti
	AzTBjmFCpOymHsp8qmMiNURQa2ylCujiNwE1t/pgfY45ZBr/sd8F9YeEUWFwuRpC2bqfnJOENh5
	1cCxdPFjXexnX9GS8zAHVtLWa2o1LItd2CG0E4EQ5wt8NNeH2if1ROQxfL6mO64epWeOH6Bu6I2
	MAueuA9M2y8JZfW8fTSVZuOcvbOS1k/MWYi8UkiJZw0BJB/jAZWZxQzsX
X-Received: by 2002:a05:7300:5b83:b0:389:9f1e:2354 with SMTP id 5a478bee46e88-389fc98443amr4849877eec.34.1797196298558;
        Sun, 13 Dec 2026 13:11:38 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:38 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 2/9] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sun, 13 Dec 2026 13:11:14 -0800
Message-ID: <20261213211121.1036527-3-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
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
index 8523b6663e0a..4da0da2ca5d6 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -375,6 +375,16 @@ static void sctp_outq_abandon_unsent(struct sctp_outq *q,
 	q->sched->sched_all(stream);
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
@@ -390,6 +400,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 			continue;
 
 		chk->msg->abandoned = 1;
+		sctp_chunk_stop_rtt(chk);
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
@@ -497,6 +508,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 
 		/* If the chunk is abandoned, move it to abandoned list. */
 		if (sctp_chunk_abandoned(chunk)) {
+			sctp_chunk_stop_rtt(chunk);
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
 
@@ -1497,6 +1509,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				    transmitted_list);
 
 		if (sctp_chunk_abandoned(tchunk)) {
+			sctp_chunk_stop_rtt(tchunk);
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, tchunk->msg);
-- 
2.47.3

