Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326883;
	b=Lr2IDNqNSY9lrxgWoLbKIzJ9oPlIi5UB4tbGtUPMD79XzHE2mN9BgA5WMLF+ygw/ml05
	 g56ONb51jHSchWqBfuxXKn09Aj+XGd2pYGTi5oO0gVPshHaeXvJPTUoty/EL4ZzDU2QqX
	 F+e90ebLsYtc+MgDbvD1CrlQHwbrGHVuJyuR+9ry7gH4HY/uUkdAI2k16jNF52XKE6qNB
	 tpTZlo4mszYLgi6ylIn0Pd454puw/p8P/2KFeTPJMv/F/kOng/t7TAFDBCFhPl36WGpGk
	 eGTppFggccd3ugOsBV0gyjN+YNn8ucY/MelNtuhAlxwk4zeXRyuiLY9j2QVPoPTiOLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RNX73b6UQBbB3zGfkMk6LCKHybWgHughQnh0qD8/RMU=;
	b=Q5xzaEKxLQSubAQys5P5MKFTCQ+NEL3MI0JfnDHTcY6P75h7KRsW1LFANq3R66yCb2uB
	 vpCYvfT2m1rER28WEoY3CEu5H8bWDWQqETtNdYLnnhqWvi9Bg4oV3xdBOn0vbTh8gXKtR
	 kcX7fpe7K9g1+Jy3IKyGkI6jElAhG4wcOr1cY+h5rRFGbGSjQDX6FAwiz7g2OD4Fi72tf
	 pbygxKTwILbP7DCiMT4IC9/RgzLsw+bcPh5HwObheVtyi9TLJ7EeXroevZWkEYuSwqmM8
	 yJvVbRxFnEhQ2jUJax6f30Z1V5ILp4WEcWZFY447G3yXRPjLnPpYvkVHsEccqXt5VoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pln30xdV;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215E7606A32E
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 23:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215E7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pln30xdV
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so6948750eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326882; x=1798931682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNX73b6UQBbB3zGfkMk6LCKHybWgHughQnh0qD8/RMU=;
        b=Pln30xdVq7Ekvb4KFT0wTYiv30mznbHJuyYa8cyhKA2JZstyNZzQ1+StuL2j694b2N
         uPm/Hypcy9mxlh0lEFQs6+w9+o8Yfm9Fp9/gLCGgUMH9kQsXfVxracIIxN8pggqnrGyV
         2J3+SWi2EEx5E1UOzSoTq/FgUdWWoyjMTb91Cv9SJh7f9bUP1T3zDaOgTbZgMgPjXjTy
         db5uhPw9am4GwkrA3L0ZLdl3djRvSmq9r7YGpLL9ukAjzJ1jk0wVptwh/QG7APjs9fWX
         nNVkXmqCzFS/v0Sy8GETPPzVZNzRq7o0y2c6SWGLVElOMaRvAyjTn6YqWMKndj85g4n8
         o2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326882; x=1798931682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RNX73b6UQBbB3zGfkMk6LCKHybWgHughQnh0qD8/RMU=;
        b=0Ou/a30Ebf6i0h6kSTeCnmGZ/EuPOWBJSbEwdq1gfP6D4dTK/13AfVY4kTfKRZEReC
         F7St9n9S2/kE9aYSuKppeDp0JBoj+kpYq6o2smptf+LajqHbMlCGxP/pdK4UOY+NaVeh
         tqd3rWYRtlGiDOOq7VWhEokgVnMtx0gdvsYZleuP81QFXNndq0hFyifis7edx38b01ez
         tlrLo1KlXwUDAkUU8CBwh5UHDM9s1ZB9+nprLXgEzBODERPU5HQyeIGe+XJKPBcXgEyV
         B7Q4LrAU22uD5VL9fJ+RLBGVxKe+Iy103DhhwkF1PBFbf4YzMOf0We9XSJhhYAiQo8eC
         mOJA==
X-Forwarded-Encrypted: i=1; AL+hErG++ppNLTtI8kccFmqHm6Q3EJwX2crmk2sPgPK0jtKgXfUeO76bpkkEujgyrv8s3i+nZmtoASwBdggfG/kG7vY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK+xe9u+ilEwmrkvoIBmpWu/JjzZgxr4ii4CtldzaqLR1fjyTY
	E+Smt7cE+OtG5hylJy3hUsxEo0DaE7kcF2cACypX1C7/NozHBbOn1HHv
X-Gm-Gg: AZFdTZfnb5Jyud8d7B3WJx8QNfExiNhpFwMwCWr5Wts32Oao7TsxFJHoeBizT+ZRxiQ
	7M2g2GBupgRS9GwYGIeyFDvKcoJhB7uSVycub7fLdCLrwzcjDffTwWHcx0Sg9eHNXXDxk0ji9P4
	qWkxsd37+agEuD60NGIqM5DNUZzFe+jPZUOFCdhPxEUka8Lren1aqM/a3x8Yn9ixrCHj1tUmkOE
	Hyosct0Qcybt0wT4AkgpptvpgdTl3U5akxmPcm6G/gPPsmq23x8LRhKM1w/H0zFCnObrQfwIJkA
	MruQ7R7uF0FeMcNSKrtj2mJDL7HWCRKOaXOTGamdhIhE77VwLfGayexfyNcZtAJykOq3FYLiRVv
	NQcPUlkqxMJZsJzSIAzGM+JuPF9B7nBkre6k4Yd5pS5+ZBN7C8AEcb17prZsqt9ewc5ZG8gVMW4
	FpOqfX+aKB3PNy1ZL5zEjpzhhaTIMU9LISkZO5ZXG1I5vqBkFAZ9qxP+mNvaVxDzzHI72cnTD/S
	xzWvUgkthIhW5eWz7Jg4GQiONpPBV1bZyblqQcnOtKbbFSjaTd/RYhNAiIctLyhmH3aCJ/D2xxn
	ILLEnefxpT0iPaqrotbK9bQ17TVOYAcqFqSv7T/Hscq83RNS5RagLfPkofnmUGsNynX+hXKzmGv
	OErgdn/yw0pIyyu2W8Zr5wT5JyLeUVCJbVO5X1dZhibAcPUdbl8MJaP+b9k3LSh2WZ3umVO1BXA
	Ixink=
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr23850765eec.3.1798326882014;
        Sat, 26 Dec 2026 15:14:42 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:41 -0800 (PST)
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
Subject: [PATCH net v3 01/10] sctp: send a FORWARD TSN for the unsent rest of an abandoned message
Date: Sat, 26 Dec 2026 15:14:28 -0800
Message-ID: <20261226231437.304988-2-austin.linux@gmail.com>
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

When a partly sent message expires before its sent fragments are
acknowledged, the SACK that acknowledges them abandons them, as
sctp_check_transmitted() checks for that before the ack.  Their TSNs
are at or below the cumulative TSN, so they don't move the
Advanced.Peer.Ack.Point and no FORWARD TSN is sent.
sctp_outq_flush_data() then frees the rest of the message without TSNs.
The peer waits for the rest forever, holding up the stream, and then
the rest of the association once later messages fill the receive
window.

The same happens when sent fragments are abandoned elsewhere and then
acked: when they are pruned for a message of higher priority, or found
expired on the retransmit queue by __sctp_outq_flush_rtx().  When
sctp_retransmit_mark() abandons them after T3-rtx, a FORWARD TSN goes
out right away, but if it is lost and they arrive, the SACK that acks
them stops it from being sent again.  Either way the unsent rest is
freed without TSNs.

RFC 3758, Section 3.5, A3 says all fragments of a message are abandoned
at the same time.  Do that wherever sent fragments are abandoned.  The
rest of the message already has its SSN or MID, so one TSN above the
cumulative TSN is enough for a FORWARD TSN to skip it: give it to the
first unsent fragment, put that on the abandoned list, and free the
others.  The FORWARD TSN goes out with the next SACK, or right away
after T3-rtx, and again with every SACK until that TSN is acked.  When
the message is pruned, the unsent fragments still count towards the
space pruning frees and in the PRIO statistics, and are still reported
in SCTP_SEND_FAILED events, as when sctp_outq_flush_data() freed them.
And since the fragment now has a TSN, report it as unsent in
SCTP_SEND_FAILED events by whether it was sent rather than by its TSN.

Found by a unit test for the I-DATA support in our userspace SCTP
message bridge application, which hung.  Over loopback, it sends a
512 KiB message with a 400 ms PR-SCTP lifetime to a receiver with a
128 KiB receive buffer that doesn't read for 1.2 s, then a second
message on the same stream.  The receive window holds back the end of
the first message while everything that was sent gets acknowledged, so
when the lifetime runs out the rest is freed unsent.  A packet capture
showed no FORWARD TSN, and the reader blocked forever on the partly
delivered message.  That was on an unmodified distribution 7.1.3
kernel with no packet loss or other fault injection, and a stock
6.12.121 kernel fails the same test every run.

The same happened with the bridge itself between two ARM64 boards: 1 MB
messages at 30 Hz with their real 50 ms lifetime, a 128 KiB receive
buffer, and netem delay 3 ms +/- 3 ms and 1% loss on the sender.  With
the sender on a 6.12.121 vendor kernel, a message stopped partway and
the receiving bridge timed out and reset the association 7 or 8 times a
minute, in 6 of 6 runs; with this patch, in none of 3.

The unsent_tail cases added to sctp_ifwdtsn.sh later in this series
reproduce this on net/main, and further cases do the same with the
message pruned for one of higher priority (unsent_tail_prio), abandoned
by T3-rtx while its first fragments are on their way and the FORWARD
TSN sent then is lost (unsent_tail_t3), and expired on the retransmit
queue (unsent_tail_rtxq).  Without this patch, no FORWARD TSN skips the
message and the next message on the stream is never delivered.  With
it, they pass in 10 of 10 runs.  With any one of the four new calls
taken out, only the cases for its path fail.  The unsent_tail cases
also fail if SCTP_SEND_FAILED events go by the TSN, and the
unsent_tail_prio cases if pruning doesn't count the unsent fragments or
report them in SCTP_SEND_FAILED events.

Fixes: e5f612969c6f ("sctp: abandon the whole msg if one part of a fragmented message is abandoned")
Cc: stable@vger.kernel.org
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/chunk.c    |  3 ++-
 net/sctp/outqueue.c | 62 ++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index bdd716b79ad0..b23a47822af9 100644
--- a/net/sctp/chunk.c
+++ b/net/sctp/chunk.c
@@ -89,7 +89,8 @@ static void sctp_datamsg_destroy(struct sctp_datamsg *msg)
 
 		asoc = chunk->asoc;
 		error = msg->send_error ?: asoc->outqueue.error;
-		sent = chunk->has_tsn ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;
+		/* Abandoned fragments can get a TSN without being sent. */
+		sent = chunk->sent_count ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;
 
 		if (sctp_ulpevent_type_enabled(asoc->subscribe,
 					       SCTP_SEND_FAILED)) {
diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 3dafa6e6cab3..2bb803a83c8f 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -342,6 +342,58 @@ static void sctp_insert_list(struct list_head *head, struct list_head *new)
 		list_add_tail(new, head);
 }
 
+/* RFC 3758 A3: abandon the unsent rest of a message along with what was
+ * sent.  The sent fragments may all be acked by now, and then only a TSN
+ * above the cumulative TSN makes a FORWARD TSN skip the message.  The rest
+ * already has its SSN or MID, so one TSN is enough: give it to the first
+ * unsent fragment and free the others.
+ *
+ * Returns the number of unsent fragments abandoned.  @pruned is for PRIO
+ * pruning, which takes the size of the fragments abandoned off *@pruned.
+ */
+static int sctp_outq_abandon_unsent(struct sctp_outq *q,
+				    struct sctp_datamsg *msg, int *pruned)
+{
+	struct sctp_stream *stream = &q->asoc->stream;
+	struct sctp_chunk *chunk, *tmp;
+	bool skip = false;
+	int n = 0;
+
+	/* Fragments are sent in order: nothing to do if the last one has a
+	 * TSN, or was already freed unsent by another path.
+	 */
+	chunk = list_last_entry(&msg->chunks, struct sctp_chunk, frag_list);
+	if (chunk->has_tsn || list_empty(&chunk->list))
+		return 0;
+
+	if (stream->out_curr == SCTP_SO(stream, sctp_chunk_stream_no(chunk)))
+		stream->out_curr = NULL;
+
+	q->sched->unsched_all(stream);
+	list_for_each_entry_safe(chunk, tmp, &msg->chunks, frag_list) {
+		if (chunk->has_tsn || list_empty(&chunk->list))
+			continue;
+
+		sctp_sched_dequeue_common(q, chunk);
+		n++;
+		sctp_chunk_fail(chunk, 0);
+		if (pruned)
+			*pruned -= chunk->skb->truesize +
+				   sizeof(struct sctp_chunk);
+		if (skip) {
+			sctp_chunk_free(chunk);
+			continue;
+		}
+		sctp_chunk_assign_tsn(chunk);
+		/* Newest TSN, so it goes last. */
+		list_add_tail(&chunk->transmitted_list, &q->abandoned);
+		skip = true;
+	}
+	q->sched->sched_all(stream);
+
+	return n;
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -350,6 +402,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 
 	list_for_each_entry_safe(chk, temp, queue, transmitted_list) {
 		struct sctp_stream_out *streamout;
+		int unsent;
 
 		if (!chk->msg->abandoned &&
 		    (!SCTP_PR_PRIO_ENABLED(chk->sinfo.sinfo_flags) ||
@@ -360,11 +413,15 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
+		unsent = sctp_outq_abandon_unsent(&asoc->outqueue, chk->msg,
+						  &msg_len);
 
 		streamout = SCTP_SO(&asoc->stream, chk->sinfo.sinfo_stream);
-		asoc->sent_cnt_removable--;
+		asoc->sent_cnt_removable -= 1 + unsent;
 		asoc->abandoned_sent[SCTP_PR_INDEX(PRIO)]++;
 		streamout->ext->abandoned_sent[SCTP_PR_INDEX(PRIO)]++;
+		asoc->abandoned_unsent[SCTP_PR_INDEX(PRIO)] += unsent;
+		streamout->ext->abandoned_unsent[SCTP_PR_INDEX(PRIO)] += unsent;
 
 		if (queue != &asoc->outqueue.retransmit &&
 		    !chk->tsn_gap_acked) {
@@ -466,6 +523,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 		if (sctp_chunk_abandoned(chunk)) {
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
+			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
 
 			/* If this chunk has not been previousely acked,
 			 * stop considering it 'outstanding'.  Our peer
@@ -642,6 +700,7 @@ static int __sctp_outq_flush_rtx(struct sctp_outq *q, struct sctp_packet *pkt,
 			list_del_init(&chunk->transmitted_list);
 			sctp_insert_list(&q->abandoned,
 					 &chunk->transmitted_list);
+			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
 			continue;
 		}
 
@@ -1466,6 +1525,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 		if (sctp_chunk_abandoned(tchunk)) {
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
+			sctp_outq_abandon_unsent(q, tchunk->msg, NULL);
 
 			/* If this chunk has not been acked, stop
 			 * considering it as 'outstanding'.
-- 
2.47.3

