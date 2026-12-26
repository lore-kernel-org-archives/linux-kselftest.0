Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326888;
	b=brccXJcBzTl466He1VGN2Ql7wSPe5Hq6+dBkCRLwgj4gWt1VN3R2vpgDgmKtwL7B6VC9
	 p2VpMVGdg7uT0lakrPKi7Xc7bYPf2p+lYaHHBTIJ4ZjW6c10OPFk5nl3HmfA2gRFhzX13
	 7RjKdENCLWj9sNFh3HTUye7+eWG+3FYVyD01QtUjje2uHfh6idvBXUPvegZAJYtcbUT/F
	 151gMd9iDooOrWO4jABqu6wWNrxL28OsfdCi2QRbfkeBIm7+hjYTrT59VWJUj8vikxWvR
	 tJph1gtotSXj2BTIpPRanViVq5fWlO679NmyZJLialrIbIeoSW+qZ9P/oKT4UByxsVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5uL8rM5Trz3BCP8tkfOYlnFuyWHlmYC+2FB2HvpIST8=;
	b=wqIiGUEV30ym3EvwAGO0gGS3ldG7apKOlGXZUVSG+ZHkv5j61pAtNA8npOZFFOAHEKdI
	 Us348PxkCxrmeAjMuFMPxExFJHYpMWj9Q1Vm9UG9MtNM/UGntSkqqJu/3n+qye4tys0A6
	 i7JlC1DQHf3aJIc1KpWJuN54cD3wKOpSGea3Eab/xuYlCu3zrjOFUb5NLPtXZMv6bURIt
	 RHWZIcpy2uGPRXwfp0bySMPNTslGQx840cox+UWxHHjC3zt30pe1bAodQ+nh+NUTLJG6S
	 3ZWwKFpKtbAxE3uPYjhWdkxO3R1hPicDWZEvpGSllYQbyEO1cX1Bv4gO7NZOGI0Btvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMxU+Obn;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856F260A3801
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 23:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856F260A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMxU+Obn
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7151818eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326888; x=1798931688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5uL8rM5Trz3BCP8tkfOYlnFuyWHlmYC+2FB2HvpIST8=;
        b=cMxU+ObnfbDGGr8SuOWc8Fq+00tSh84Wpgb/eckhCyPeYHHC5ymyVFQ0MTny7W0SV5
         uaXuwMnByvfwu3srjKoMt67UHJbP7UXYSoiMKUpNHNUICWel4o3T7iiPIcmAU5pdDfo7
         sRdJJSx4MA2sYJnM/hnT0OedBtxtxQwRgZdRCBMJeS9Ro8Cq2jdyMnUlSarjOsE3dhBG
         NocU2ZWEvsBvbahezEAzci/dUznuo/7/HufwokRQW1jcq1l0w3fYAebuACA0njPKafrs
         nHlSTyaDSiy6CqQLQg/Z3YQDEybAc0Lc9Hv42vFOVqY6JAcJWyNdM6KuIa9T9GPMy7uE
         wu2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326888; x=1798931688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5uL8rM5Trz3BCP8tkfOYlnFuyWHlmYC+2FB2HvpIST8=;
        b=oC83qZobKbDekfGe0d7opq8SLmmqZcYwKastkB/7et5C5qVfYHRFgT/2IJjavs9Emw
         +cbvQcOhLGeQOUDI0jrjkJCOwbvTIV54bX7s7VBgRuB6Tz2ripXZoJ+UoTbaejNd6jks
         NTu0YucfkreGKzvO69ASSUcpOZrFHDspqr5Zqr5zoruCaA6s7ObrSps2ucWanjcSBk3q
         8JS8lkmDTpk/A73s7jY+Iab1CTiHY0RvWpk5JMLXNcEB1IwAwEcamjuPHpMcDDhRWbra
         4CJJXG45dJW9nt46GhCpSM27HBdO432YsEpiGh78d2L3iE8yp0tCmLTHHmj+INtt6QDI
         i/XA==
X-Forwarded-Encrypted: i=1; AL+hErGevUmO4H7k4ct2W5U2HmJQHNX7IHLh5h/GnPi8dMphXOYi4akkWXdkYxvoB8t5xJxvllti+zUhxYpmYjWFBoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa9jThEKEicaQ+aS3gQHvqURba2mpEDUne0vYVN+XjcYdByHrs
	LxmH/uP4zAz5JF9Xd+C6g0MGkZkbOjZ6hcOw/r5shqxWh5Gtac0FVFTa
X-Gm-Gg: AZFdTZedths51cfRurVu6199T5YecoQzmeWktnFMH9RHFOYmy/0jimuz76BJ6/FZ5co
	t+2rTOGk4s58DGXBb1I5TiLOqayYq0iOrA5/LTCUchVeOCAyyq50QPqoAa7inbA4Ci39apwbVgj
	cXDGb9PXXwANg4JwzJ9nJMDQ7sMhT7HxG9nqNns0hjNGJ/YKWN/h3ZrtUQx6rwO7OCUTRkY/XNc
	vlMAkTJpTPABMZN4mv0rxOOJxuePv2Rg70Ape+RYpVs6TCWPgmYaQBOxQM9nZAMRFsWNJkNY70k
	zw6sbHRBNg5d0/LEKFK9VCkoGS785R6N2fnlU6C0NxWM7EOQ3wKhdLDQk2ppiiAnvQtq0VhmErh
	3lr9WunqFLhxKXVJLQE8uO2L//Wzq5l5+K5WqE748KbWHTa9Gv6s0WXcT2q4majwxkYjFqzrzdy
	g046phzhuLFZz9gs5PRf06laLeRvkxj+dzo8+0wsonAAto4SFXrtVRa0+otLJ7bJv/Ur5qkRMjP
	6JhT7fG7EfiKViguueMe/6T6XKi7E6pvnmR3BuC4GcdU8lpv4TX3XkjFv9JRjB/mQoc2fA8n/hD
	RWBwubkeY05xyfKACmAeGM0osDC3WQi/dVR3QThKyA1MGq2pd+dY1i7fRYykwdhtiyOk6MUFzXQ
	GYnfmeTY/aKQp1HMKdJVlUEQzlEjlvGPmIOQENGI3D1TBjMpNSwytUGDzzDHJfnr/MKmuNQsXl/
	yrag==
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr21643809eec.11.1798326887545;
        Sat, 26 Dec 2026 15:14:47 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:47 -0800 (PST)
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
Subject: [PATCH net v3 07/10] sctp: only abort the partial delivery a FORWARD TSN skips
Date: Sat, 26 Dec 2026 15:14:34 -0800
Message-ID: <20261226231437.304988-8-austin.linux@gmail.com>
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

sctp_report_fwdtsn() aborts partial delivery unconditionally, even when
the message being handed over is live and the FORWARD TSN is about an
earlier one, as a retransmitted FORWARD TSN often is.  The application
loses a reliable message, the rest of its fragments are stranded in the
reassembly queue, and the stream stalls until the association dies.

Track which message partial delivery is on and the TSN of its first
fragment, and abort only if the FORWARD TSN skips that message.  The new
cumulative TSN only moves over TSNs that were acked or abandoned, and a
sender assigns the fragments of a message TSNs in sequence (RFC 9260,
Section 6.9), so the message is skipped if the cumulative TSN reaches
its first fragment.  It may stop anywhere in the message: a sender
without "sctp: send a FORWARD TSN for the unsent rest of an abandoned
message" frees the rest without TSNs.  A FORWARD TSN about an earlier
message stays below it.  An ordered message named by a FORWARD TSN is
skipped too, also if the cumulative TSN doesn't reach it, which only a
peer that breaks RFC 3758 sends.  An unordered message can only be
skipped by TSN.

Partial delivery can now go on while sctp_ulpq_skip() releases messages
from the ordering lobby.  A whole message reassembled from fragments
keeps the flags of its first fragment, so sctp_ulpq_tail_event() would
put it on the receive queue as the end of the message in partial
delivery.  Send it to the partial delivery lobby, like a message that
wasn't fragmented.

This needs "sctp: only start partial delivery when the message can
finish", earlier in this series, and should be backported with it.
Without it, partial delivery can start on a message above the
cumulative TSN.  A FORWARD TSN for the messages below it then moves the
cumulative TSN past the fragments already queued, and the partial
delivery this keeps doesn't continue until more fragmented data arrives.
It also needs "sctp: end partial delivery when the association
restarts": until then, a FORWARD TSN is what ends a partial delivery
that a restart leaves behind.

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
fwdtsn_reaches_unordered_pd and fwdtsn_reaches_pd_start check the same
for a FORWARD TSN that stops at a fragment handed over, the last or the
first, fwdtsn_names_ordered_pd for one that names the message and stops
at its first fragment, and fwdtsn_names_pd_only for one that only names
it.  pd_lobby_reaped checks that a message the FORWARD TSN releases on
another stream waits for the partial delivery to end.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 include/net/sctp/ulpqueue.h  |  7 +++++++
 net/sctp/stream_interleave.c | 10 ++++++++--
 net/sctp/ulpqueue.c          | 35 ++++++++++++++++++++++++++++++++---
 3 files changed, 47 insertions(+), 5 deletions(-)

diff --git a/include/net/sctp/ulpqueue.h b/include/net/sctp/ulpqueue.h
index d0ea6e4a713d..fc3eccfe30d7 100644
--- a/include/net/sctp/ulpqueue.h
+++ b/include/net/sctp/ulpqueue.h
@@ -28,6 +28,13 @@
 /* A structure to carry information to the ULP (e.g. Sockets API) */
 struct sctp_ulpq {
 	char pd_mode;
+	/* The message in partial delivery, and the TSN of its first
+	 * fragment.
+	 */
+	__u32 pd_first_tsn;
+	__u16 pd_sid;
+	__u16 pd_ssn;
+	bool pd_unordered;
 	struct sctp_association *asoc;
 	struct sk_buff_head reasm;
 	struct sk_buff_head reasm_uo;
diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 762a8bdeecac..b05ef8f894ed 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -1254,8 +1254,14 @@ static void sctp_report_fwdtsn(struct sctp_ulpq *ulpq, __u32 ftsn)
 	sctp_tsnmap_skip(&ulpq->asoc->peer.tsn_map, ftsn);
 	/* purge the fragmentation queue */
 	sctp_ulpq_reasm_flushtsn(ulpq, ftsn);
-	/* Abort any in progress partial delivery. */
-	sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
+	/* Only if this skips the message in partial delivery.  ftsn only
+	 * moves over TSNs that were acked or abandoned, and the fragments
+	 * of a message have consecutive TSNs, so reaching its first one is
+	 * enough: a sender may have freed the rest without TSNs.
+	 * sctp_ulpq_skip() catches the message being named past ftsn.
+	 */
+	if (TSN_lte(ulpq->pd_first_tsn, ftsn))
+		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
 }
 
 static void sctp_intl_reasm_flush_mid(struct sk_buff_head *reasm, __u16 sid,
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 6ad23079f654..143c9b6ed18c 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -179,6 +179,16 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 	ulpq->pd_mode = 1;
 }
 
+/* Remember which message @event, the start of a partial delivery, is from. */
+static void sctp_ulpq_pd_track(struct sctp_ulpq *ulpq,
+			       struct sctp_ulpevent *event)
+{
+	ulpq->pd_first_tsn = event->tsn;
+	ulpq->pd_sid = event->stream;
+	ulpq->pd_ssn = event->ssn;
+	ulpq->pd_unordered = !!(event->msg_flags & SCTP_DATA_UNORDERED);
+}
+
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
@@ -196,6 +206,17 @@ static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 	return sctp_clear_pd(sk, asoc) | ret;
 }
 
+/* A whole message: not fragmented, or reassembled from all its fragments,
+ * which keeps the flags of the first one.
+ */
+static bool sctp_ulpevent_is_whole(const struct sctp_ulpevent *event)
+{
+	__u16 frag = event->msg_flags & SCTP_DATA_FRAG_MASK;
+
+	return frag == SCTP_DATA_NOT_FRAG ||
+	       (frag == SCTP_DATA_FIRST_FRAG && event->msg_flags & MSG_EOR);
+}
+
 int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
 {
 	struct sock *sk = ulpq->asoc->base.sk;
@@ -239,8 +260,7 @@ int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
 			 * because we don't truly support stream interleaving.
 			 */
 			if ((event->msg_flags & MSG_NOTIFICATION) ||
-			    (SCTP_DATA_NOT_FRAG ==
-				    (event->msg_flags & SCTP_DATA_FRAG_MASK)))
+			    sctp_ulpevent_is_whole(event))
 				queue = &sp->pd_lobby;
 			else {
 				clear_pd = event->msg_flags & MSG_EOR;
@@ -522,8 +542,10 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_reassembled(struct sctp_ulpq *ul
 			retval = sctp_make_reassembled_event(asoc->base.net,
 							     &ulpq->reasm,
 							     pd_first, pd_last);
-			if (retval)
+			if (retval) {
+				sctp_ulpq_pd_track(ulpq, retval);
 				sctp_ulpq_set_pd(ulpq);
+			}
 		}
 	}
 done:
@@ -698,6 +720,8 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_first(struct sctp_ulpq *ulpq)
 done:
 	retval = sctp_make_reassembled_event(ulpq->asoc->base.net, &ulpq->reasm,
 					     first_frag, last_frag);
+	if (retval)
+		sctp_ulpq_pd_track(ulpq, retval);
 	return retval;
 }
 
@@ -1012,6 +1036,11 @@ bool sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
 	if (SSN_lt(ssn, sctp_ssn_peek(stream, in, sid)))
 		return false;
 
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

