Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196302;
	b=QL5Ox4jaWSbrgDWhA4mwl/+QYCdQjJaADR2y4qsIXBc/+ZXxXFJu988WB0Az74Lrq8n7
	 vqFHfWpfSPCT9WyxIGavDWE4hBisOxTwijAdfq1hHCm9vjGtzGEv9YkUxfAZ1qlDD4pdN
	 uAlbFL92hP1YAePu8W8gkiLCLw4TVxue/tXoNUoMuxv9AMR281E7SfBOeLWLgfJsDmH1L
	 cCs1r1t8IfRu4kglqYQ7X0jUK9ejYTsVvAgbh/iWoaubwAQz7i2LsKnJbMNag2njnb2ti
	 gavF2609zGmcYVKjDcEkLg1NhOQX8F7vCLz2fx8akoqlJUY45mkjmB2eRKruqNZct6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/EEnvzfMbD8lQ9zgm3+dTRzweLSlarFO2FLi2zOpGn0=;
	b=UDAlWxdUy2xjAK2QniN7LvlABfGyNKZr0i1ocr9c8Pjs00M1pM3kCuyJTS+f2tllK5J5
	 WRkogzqDeOdNIsPKE+TxXP8nqs+55rstwGxI4ALXZGOb8wPSY6xzdiC4hwVrYW+HVS4F9
	 15ie64IghP5smiTTbKoalr8utK5Y+URQ4dy1LWbOHtHohX+rTqW8S34NiifsySD29uQcQ
	 fMLlHzvbY6ve7e2UcU1Jg3kaIPO3FhKwRW3yS6YxynkD8SCuYHwyeS3XA4kJyqtRkF3SK
	 5tgprTdABku+y/DaaRTQf1Cs/lbAMN4JHoJDCWxE+r8r3d8DXgPxwIV0LW5cKCmtF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoQeln5j;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5476606A6A7
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 21:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5476606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoQeln5j
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b62e916f9dso1658365c88.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 13:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196301; x=1797801101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EEnvzfMbD8lQ9zgm3+dTRzweLSlarFO2FLi2zOpGn0=;
        b=FoQeln5jxnQdxxootOVrue6EFcTJxZinE21GNEPrOWONkYKl6jE3M1YZW7/7+ufxj0
         kPq61zmFbELNu/qCpHpl6rqG6uz8KnjiQm4sZ6lZsOCbMuC8TEBDI/cxbIBX+v7Iriei
         ESNqfDOL6LAzNsW4Fxpg+KGetLU+pTZGd9fkjqZb5vN9Phrzy41gN89Ig5THWUYgkOPs
         KLfQSYDJawnC4nbeY+V9kwDlYm9cYpiYZ0FCLLuq+AglNHJH16gXdasm9oyu+Pqw2AEh
         mR5P4rUUx0hiw5o3cNM2ENOsvfiJzk2Jlk+Ql9Am+Hq6eRIu/aj47Ap50+t3JbHMizsL
         z1MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196301; x=1797801101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EEnvzfMbD8lQ9zgm3+dTRzweLSlarFO2FLi2zOpGn0=;
        b=SIVCdUNnpGXverIK/qnLnY5UYSj1uJ1IYUVtfe0qqmc/+dMY789g1dKRBgE2Kor7BW
         0PMICUTlOERE1aZIvILCCo8w+rXaWmkL+YbJsklf4kls0B5zYz9I6fFmCQ/FLSbP4RAA
         TktL9yFlxdXOg1zzNfDxatlYR3l//FfYUWDrDx8aSp7TLbKnVa1sASvOGdloSVSEtD3q
         johz8JWReYES6HspR+bwQrisWK8CgX/HiUNk7/9XGyEWiYi8TrxDJmgJgwfXSbuJZaWk
         gNpWA5w7Kx+lbi1nSMRl8+uynC7gvGoBN+C9YCSWgCVEmmM09a4mE4PMB9uBnCfnd6cn
         cX0Q==
X-Forwarded-Encrypted: i=1; AL+hErHKRAUNpN4vOF8gfcjFMKceVMSxnNOrxR+D2xETRskNFeWD1S5JhqYA4gIjw4WqzZwYJi9aLlIYmkTHQcmfSzo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y+Qn4wPfWrCRXyna6DLsS6Jv5GvOro12A4sLjXHFQNWYG+1MN
	BiG7p5MdQbKeLh1PbolpXSQMaQ5R3fXvdc6jsew0F7SBcc+iNOmcV3Lz
X-Gm-Gg: AZFdTZd5pKvqiNxxNlNTxHchDu74+D4xbBQc5w2hv3Wu66h4dH/BHrE2MpDBH1qx5KF
	ZLhCV8gfLFba87cMHeSt10SmUPojIi9wlfiPiq02HO9eSg0jGTzz51/iydaxqnlZ16bHz76TFCy
	JVQwgIj8LAeAf6v7JbTN6P8XgX3S+fwE5airlbSkhmsV7wWmja6wi3O4mCVch/JEqdZ013XRsdl
	IbvG0fXuliSlvr/sWR6QOMgeOzaodV/8KzZZ0inLZQ1903VoU710S23xEEtexjQHDFpgBKYjFEo
	wnQRcc/aU4kH3VvHJI/HdV38Z+emi9C8LVt9Pr5wpBB1eA4594dDSm3zP7Dt8oNitCKBhITNWrU
	/oE93UPHf43mgI9uVLh3xzzPystNE8xek35WuyxyK5hoURegjX9zkbC67AglHZA7Vopnz58/Xys
	CJQhIkjDuFOjHODIsN6bH8rVfT1tsndyOKg0JjOu9KFQTpRc9XP8WQxcyTBLX6XgTokM+Yenh9i
	SNsODkpCy3nb25GI8MwjigUGLuNAZxIwRlKkZZl8u39083Ds6CqU+ReLmuKZVV/ksCVmbHAkKfT
	xSycDd3LKH31Ov0c3qCCEFSqE2HKkZlKCzORp3T0KUZ+x8qQUmm72yfHlOqmDJuYykbWPprSE57
	LtyQ+rcmo7KCljOJoJVHeLaxSkQMUwGoDHCRM7PXllBzI1Q8ZQeoo9tNPFmlE6OHWsKEIgsV994
	yaOA==
X-Received: by 2002:a05:7300:6da1:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389fc9a2c7amr5745686eec.41.1797196301020;
        Sun, 13 Dec 2026 13:11:41 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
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
Subject: [PATCH net 5/9] sctp: only abort the partial delivery a FORWARD TSN skips
Date: Sun, 13 Dec 2026 13:11:17 -0800
Message-ID: <20261213211121.1036527-6-austin.linux@gmail.com>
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

sctp_report_fwdtsn() aborts partial delivery unconditionally, even when
the message being handed over is live and the FORWARD TSN is about an
earlier one, as a retransmitted FORWARD TSN often is.  The application
loses a reliable message, the rest of its fragments are stranded in the
reassembly queue, and the stream stalls until the association dies.

Track which message partial delivery is on and the TSN of the last
fragment handed over, and abort only if the FORWARD TSN skips that
message.  The new cumulative TSN only moves over TSNs the sender
abandoned, so the message is skipped if it reaches that fragment.  It
may stop there: a sender without "sctp: send a FORWARD TSN for the
unsent rest of an abandoned message" frees the rest without TSNs.  A
FORWARD TSN about an earlier message stays below it, as a sender
assigns the fragments of a message TSNs in sequence (RFC 9260, Section
6.9).  An ordered message can also be skipped by name while the rest of
it is above the new cumulative TSN.  An unordered message can only be
skipped by TSN.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large messages, some with
PR-SCTP lifetimes, over a link with loss and reordering added by netem
to a receiver with SCTP_PARTIAL_DELIVERY_POINT set.  On an unmodified
distribution 7.1.3 kernel in a VM, a live reliable message was lost in
3 of its 8 cases.  On a stock 6.12.121 kernel on an ARM64 board, one
case lost the association in 2 of 2 passes, though it also needed other
fixes to pass.

The fwdtsn_beside_live_pd case of sctp_inject.sh, added later in this
series, reproduces this on net/main.  Without this patch, the partial
delivery is aborted and the rest of the message is never delivered.
With it, the case passes.  The fwdtsn_skips_unordered_pd and
fwdtsn_skips_ordered_pd cases check that a partial delivery the
FORWARD TSN does skip is still aborted, and only once.
fwdtsn_reaches_unordered_pd checks the same for a FORWARD TSN that stops
at the last fragment handed over, and fwdtsn_names_ordered_pd for one
that names the message but stops below that fragment.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 include/net/sctp/ulpqueue.h  |  7 +++++++
 net/sctp/stream_interleave.c |  9 +++++++--
 net/sctp/ulpqueue.c          | 31 ++++++++++++++++++++++++++++---
 3 files changed, 42 insertions(+), 5 deletions(-)

diff --git a/include/net/sctp/ulpqueue.h b/include/net/sctp/ulpqueue.h
index 60f6641290c3..55ac6873fbd9 100644
--- a/include/net/sctp/ulpqueue.h
+++ b/include/net/sctp/ulpqueue.h
@@ -28,6 +28,13 @@
 /* A structure to carry information to the ULP (e.g. Sockets API) */
 struct sctp_ulpq {
 	char pd_mode;
+	/* The message in partial delivery, and the TSN of the last fragment
+	 * handed over.
+	 */
+	__u32 pd_last_tsn;
+	__u16 pd_sid;
+	__u16 pd_ssn;
+	bool pd_unordered;
 	struct sctp_association *asoc;
 	struct sk_buff_head reasm;
 	struct sk_buff_head reasm_uo;
diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 190615f76674..49d5805e245e 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -1257,8 +1257,13 @@ static void sctp_report_fwdtsn(struct sctp_ulpq *ulpq, __u32 ftsn)
 	sctp_tsnmap_skip(&ulpq->asoc->peer.tsn_map, ftsn);
 	/* purge the fragmentation queue */
 	sctp_ulpq_reasm_flushtsn(ulpq, ftsn);
-	/* Abort any in progress partial delivery. */
-	sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
+	/* Only if this skips the message in partial delivery.  ftsn only
+	 * moves over abandoned TSNs, so reaching a fragment handed over is
+	 * enough: a sender may have freed the rest without TSNs.
+	 * sctp_ulpq_skip() catches the message being named past ftsn.
+	 */
+	if (TSN_lte(ulpq->pd_last_tsn, ftsn))
+		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
 }
 
 static void sctp_intl_reasm_flush_mid(struct sk_buff_head *reasm, __u16 sid,
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 96ac3490065e..5301944a8767 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -179,6 +179,16 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 	ulpq->pd_mode = 1;
 }
 
+/* Remember which message @event handed over fragments of, up to @last_tsn. */
+static void sctp_ulpq_pd_track(struct sctp_ulpq *ulpq,
+			       struct sctp_ulpevent *event, __u32 last_tsn)
+{
+	ulpq->pd_last_tsn = last_tsn;
+	ulpq->pd_sid = event->stream;
+	ulpq->pd_ssn = event->ssn;
+	ulpq->pd_unordered = !!(event->msg_flags & SCTP_DATA_UNORDERED);
+}
+
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
@@ -500,11 +510,15 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_reassembled(struct sctp_ulpq *ul
 		cevent = sctp_skb2event(pd_first);
 		pd_point = sctp_sk(asoc->base.sk)->pd_point;
 		if (pd_point && pd_point <= pd_len) {
+			__u32 last_tsn = sctp_skb2event(pd_last)->tsn;
+
 			retval = sctp_make_reassembled_event(asoc->base.net,
 							     &ulpq->reasm,
 							     pd_first, pd_last);
-			if (retval)
+			if (retval) {
+				sctp_ulpq_pd_track(ulpq, retval, last_tsn);
 				sctp_ulpq_set_pd(ulpq);
+			}
 		}
 	}
 done:
@@ -522,7 +536,7 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_partial(struct sctp_ulpq *ulpq)
 {
 	struct sk_buff *pos, *last_frag, *first_frag;
 	struct sctp_ulpevent *cevent;
-	__u32 ctsn, next_tsn;
+	__u32 ctsn, next_tsn, last_tsn;
 	int is_last;
 	struct sctp_ulpevent *retval;
 
@@ -576,8 +590,11 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_partial(struct sctp_ulpq *ulpq)
 	 * further.
 	 */
 done:
+	last_tsn = sctp_skb2event(last_frag)->tsn;
 	retval = sctp_make_reassembled_event(ulpq->asoc->base.net, &ulpq->reasm,
 					     first_frag, last_frag);
+	if (retval)
+		sctp_ulpq_pd_track(ulpq, retval, last_tsn);
 	if (retval && is_last)
 		retval->msg_flags |= MSG_EOR;
 
@@ -622,7 +639,7 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_first(struct sctp_ulpq *ulpq)
 {
 	struct sk_buff *pos, *last_frag, *first_frag;
 	struct sctp_ulpevent *cevent;
-	__u32 ctsn, next_tsn;
+	__u32 ctsn, next_tsn, last_tsn;
 	struct sctp_ulpevent *retval;
 
 	/* The chunks are held in the reasm queue sorted by TSN.
@@ -677,8 +694,11 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_first(struct sctp_ulpq *ulpq)
 	 * further.
 	 */
 done:
+	last_tsn = sctp_skb2event(last_frag)->tsn;
 	retval = sctp_make_reassembled_event(ulpq->asoc->base.net, &ulpq->reasm,
 					     first_frag, last_frag);
+	if (retval)
+		sctp_ulpq_pd_track(ulpq, retval, last_tsn);
 	return retval;
 }
 
@@ -966,6 +986,11 @@ void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
 	if (SSN_lt(ssn, sctp_ssn_peek(stream, in, sid)))
 		return;
 
+	/* Its next fragment may be above the ftsn, see sctp_report_fwdtsn(). */
+	if (ulpq->pd_mode && !ulpq->pd_unordered && ulpq->pd_sid == sid &&
+	    !SSN_lt(ssn, ulpq->pd_ssn))
+		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
+
 	/* Mark that we are no longer expecting this SSN or lower. */
 	sctp_ssn_skip(stream, in, sid, ssn);
 	sctp_stream_in(stream, sid)->skip_mid = ssn;
-- 
2.47.3

