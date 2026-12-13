Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196295;
	b=GmNwrM2+m1rcgLnwz1dZzuY6IvlPLmPXzRGv29GAWq5UDSau1uWP85q2x9KxR9rrIV9Q
	 9G5PdKrn2qSQlUxiX+/GWJMLRmeh7RzjApRkzIzuBjCu8pWgFvyDD/ocAv2DU/3mEEfIM
	 j4wm7Idu4/EneAq36WWUNHrC/IufOJ8i2tFocE7Vl6dLdOniMeja9yLlzR5WFi0M+4Eim
	 OkAjTdIT8hzKvU4fGFXb0kp/e9dvH+aec4qfsqWdj1ZsAHQU/sttZJqYmezOdF8tjYh/t
	 QPDntSq7T2ofFKVzCXKrxFLJMQGP/bTMcb7ffj0i8NVSU6OD4eP846CjtmkeW2Yk28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gZRS8pzRZ3WPkii2fMKD74K75DUl7DtR1FruklDd/u4=;
	b=SnTsQzRserZygNrDVWvoYmltPsHsq3dbpu/AX+b8HcMPQJpxTuMAHOxKNNFArS68BhAh
	 NB8taLWqV6h6nybLY4vFuQAo1Zr275r9heZwkUElgr8P1kgZ6Pu+5UdOalB1o9qJxFPaZ
	 oLS+KAkzhrTA3UsK83kFae7kuVlTSnLn/L5N2uU2o2dLoWJt/f2yifafQHuBNnpIOdhGO
	 qHCYxH8uK5FbWDmmhl+/WpwfDcxyC0QnUryFgrWoiJu2MCvqK+zZC3QkfzmkCB4ZXXyL5
	 HDEeDSQlTXRfzfHSOKLubHlpZ1GUmQE5goJpM5LnJ0gyY0BCbuvyLQ78udT2LmaU8VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSmEn2pC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB6B606A334
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 21:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB6B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSmEn2pC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso353349eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 13:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196294; x=1797801094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZRS8pzRZ3WPkii2fMKD74K75DUl7DtR1FruklDd/u4=;
        b=pSmEn2pCCWwZjmg6wi4MstiFlC08A/OqoL62pB4C//JMjbvU3QEonmSQ6cChlJpzqb
         mRSB8l7/PAeW76h/fxBUAGcJBEKqctcY0yGFs1KGTtk7+vxfOtGjzWr1WTiSj+xvQ6hs
         uzY0cL+z4A5MJEDo11RAS+os14ymR8S2nqGMp8Do8i6H6Kwn4ow6V5x3EASD7mOwu2Jh
         PQKlROyuTyOPVenhzoNV+nrDt4hekzAI50/3KgbXPLt1dTLEI1fvlnmrWC/xOMjpv2XA
         1mowgsiyjl+HcbLBFPVeCRvJ5KUfp5z6Tt8Y5UFJuBKtVOwvr7tySy847yTSfORjIEjS
         1gFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196294; x=1797801094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZRS8pzRZ3WPkii2fMKD74K75DUl7DtR1FruklDd/u4=;
        b=ZjjMxFbO/EVihaDwMBMHrLusLFnyUPlsMfbkiwUCl5GbriKPGKu5jCQ+PoJdiKzHpP
         XtoCR3tDwMkms96rlO/PmOobHvWHPZdVPzU25Q8HSBgVqV1FDYJYV6VGB82aSqbzSFUz
         2acQ1E3QWUxQe0w37SCdL22iKnJZ7XrP/6FWa21P0EwUQcir7Na237eCgdjn6sfP9IX2
         37QEPvy2F0HcxN+3chpgghC/tH5FG/p17JGodnzRz6+MJOxiR7eiZfeDigCVbB1Ojr9Q
         7W9yd5+QYyTMOLmwEcEg/hiNYzlUapcbHLH3CaSVjAAA7oljUKjjwSBRb14cU6jmcCKR
         aqvw==
X-Forwarded-Encrypted: i=1; AL+hErFrtsrRP7CGZuwIAIxlZkQRibLHIKklIWlVAIU6ykKQTFvB41wDb1TZUymBESYb3I/Yp4v7+4aZv9a1Rkn+4NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/D6Q6DO0pfqzlBp1Mka/VUtJCD2840m5pQombkFQIvqDnbyFl
	/h8i1Pa7suwwqxjwg0ShAssN1Jfshn3/yE/uac1171My4rdld55bHvuj
X-Gm-Gg: AZFdTZdt/ZE2HwgwAeYsk1GKg0u5jpeSy5IBWXP7pR7cxVZXQvf5kHzkIy+TWd8xARM
	YtEgWcv5QVTlo1r35UDwVw2Ig80NBJVavoVFlQGShrqPoa0d/In/vHH2g4hDtqILaEO2z3y1rQL
	y+z32CzkZJuAfVL2ITDNzfOUQpCpFtlkCBwMSGX63VpzJ67uIU8P9lRSDBUz6hBrMaJSp06YKof
	BImvqUlV0IIEnglvqBtv0rCBXM7PWgUIJKyJcLDAJpZMANoqBaHfRtiW0XmZ8sSQ49ijIEGhzU+
	b9JunHcEv+17KL1bsIax7qFBizcCQlIw8ot8qF1EZcV2wxfKMGljKKrkxgX3hOeIS/yI9zhAk56
	pkkXthRpDFMrXhL5OS6K+8eb2NeRW8LI8yrNKw4NC1uMP7LzsNepdrPqRK/WWjDpPSu6LWVI7gG
	YAwwksTWUJ0IXxddBoTwyppxFVgiJn0/VSTwU6M3Y+ZxxDHOk75vynTINBIOxqb7fAY8Tb/pPpB
	eYd1TsCwOEYOf+m3ipyQ/BoMWtTl4WzTrxChlnZ9gZkvHsl6A4sDW09GMl1LB0LgW0hoPyHOaiz
	FJSdDby7D9ssgN3Rc7oDvY5Me83DWvQJc5+3XozP7WbopRM1SDgCpNBd9lAAncSP1UuozxGPpyK
	WrZyQa/WdfR2OFNOKBmrj56873nn83jjIOeQqk2WOMvqxDRxqh363W/Rx
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389fc92e725mr4784677eec.6.1797196294192;
        Sun, 13 Dec 2026 13:11:34 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:33 -0800 (PST)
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
Subject: [PATCH net 1/9] sctp: send a FORWARD TSN for the unsent rest of an abandoned message
Date: Sun, 13 Dec 2026 13:11:13 -0800
Message-ID: <20261213211121.1036527-2-austin.linux@gmail.com>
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

When a partly sent message expires before its sent fragments are
acknowledged, the SACK that acknowledges them abandons them, as
sctp_check_transmitted() checks for that before the ack.  Their TSNs
are at or below the cumulative TSN, so they don't move the
Advanced.Peer.Ack.Point and no FORWARD TSN is sent.
sctp_outq_flush_data() then frees the rest of the message without TSNs.
The peer waits for the rest forever, holding up the stream, and then
the rest of the association once later messages fill the receive
window.

RFC 3758, Section 3.5, A3 says all fragments of a message are abandoned
at the same time.  Do that in sctp_check_transmitted(): give the unsent
fragments TSNs and put them on the abandoned list, so that the FORWARD
TSN generated right after skips the whole message.  The other places
that abandon sent chunks only see ones above the cumulative TSN, so a
FORWARD TSN is sent for those already.

The unsent rest can be longer than the peer's TSN map, and the peer
drops a FORWARD TSN beyond that, so skip at most that far at a time.
And since these fragments now have TSNs, report them as unsent in
SCTP_SEND_FAILED events by whether they were sent rather than by their
TSN.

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
reproduce this on net/main.  Without this patch, no FORWARD TSN is sent
and the next message on the stream is never delivered.  With it, they
pass in 10 of 10 runs.  The other two changes have tests too: the
unsent_tail_long cases, whose unsent rest is longer than the TSN map,
fail without the limit in sctp_generate_fwdtsn() and
sctp_generate_iftsn(), and the unsent_tail cases fail if
SCTP_SEND_FAILED events go by the TSN.

Fixes: e5f612969c6f ("sctp: abandon the whole msg if one part of a fragmented message is abandoned")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/chunk.c             |  3 ++-
 net/sctp/outqueue.c          | 37 ++++++++++++++++++++++++++++++++++++
 net/sctp/stream_interleave.c |  3 +++
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index 0ed251421cda..c69c4a15393f 100644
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
index 3dafa6e6cab3..8523b6663e0a 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -342,6 +342,39 @@ static void sctp_insert_list(struct list_head *head, struct list_head *new)
 		list_add_tail(new, head);
 }
 
+/* RFC 3758 A3: abandon the unsent rest of a message along with what was
+ * sent, giving it TSNs so that a FORWARD TSN can skip the whole message.
+ */
+static void sctp_outq_abandon_unsent(struct sctp_outq *q,
+				     struct sctp_datamsg *msg)
+{
+	struct sctp_stream *stream = &q->asoc->stream;
+	struct sctp_chunk *chunk;
+
+	/* Fragments are sent in order: nothing to do if the last one has a
+	 * TSN, or was already freed unsent by another path.
+	 */
+	chunk = list_last_entry(&msg->chunks, struct sctp_chunk, frag_list);
+	if (chunk->has_tsn || list_empty(&chunk->list))
+		return;
+
+	if (stream->out_curr == SCTP_SO(stream, sctp_chunk_stream_no(chunk)))
+		stream->out_curr = NULL;
+
+	q->sched->unsched_all(stream);
+	list_for_each_entry(chunk, &msg->chunks, frag_list) {
+		if (chunk->has_tsn || list_empty(&chunk->list))
+			continue;
+
+		sctp_sched_dequeue_common(q, chunk);
+		sctp_chunk_fail(chunk, 0);
+		sctp_chunk_assign_tsn(chunk);
+		/* Newest TSN, so it goes last. */
+		list_add_tail(&chunk->transmitted_list, &q->abandoned);
+	}
+	q->sched->sched_all(stream);
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -1466,6 +1499,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 		if (sctp_chunk_abandoned(tchunk)) {
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
+			sctp_outq_abandon_unsent(q, tchunk->msg);
 
 			/* If this chunk has not been acked, stop
 			 * considering it as 'outstanding'.
@@ -1878,6 +1912,9 @@ void sctp_generate_fwdtsn(struct sctp_outq *q, __u32 ctsn)
 			list_del_init(lchunk);
 			sctp_chunk_free(chunk);
 		} else {
+			/* The peer drops a FORWARD TSN past its TSN map. */
+			if (TSN_lte(ctsn + SCTP_TSN_MAP_SIZE, tsn))
+				break;
 			if (TSN_lte(tsn, asoc->adv_peer_ack_point+1)) {
 				asoc->adv_peer_ack_point = tsn;
 				if (chunk->chunk_hdr->flags &
diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 1113b3455369..b0e3baa80369 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -1118,6 +1118,9 @@ static void sctp_generate_iftsn(struct sctp_outq *q, __u32 ctsn)
 		if (TSN_lte(tsn, ctsn)) {
 			list_del_init(lchunk);
 			sctp_chunk_free(chunk);
+		} else if (TSN_lte(ctsn + SCTP_TSN_MAP_SIZE, tsn)) {
+			/* The peer drops an I-FORWARD-TSN past its TSN map. */
+			break;
 		} else if (TSN_lte(tsn, asoc->adv_peer_ack_point + 1)) {
 			__be16 sid = chunk->subh.idata_hdr->stream;
 			__be32 mid = chunk->subh.idata_hdr->mid;
-- 
2.47.3

