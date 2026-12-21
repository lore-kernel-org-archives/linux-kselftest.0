Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812162;
	b=3mTj/0KGgsckALVG4IBvVERRGmOobj0ae2evvyXrMCjAysmExmlvTgDD4MRa0uIZo8On
	 c5fXHbgdkGHk4Y/Dus5xdz9Cn42LJbzTi8zNC/+F5uLgvFhRdaeZ2HMJO9FdCfMVz1epW
	 DWnwjLXUaY7i1fmGV7RG7pM+aBk6fujtyKtHG+AsU5fY8dusKo0Gh2NLbP9IvKgyEOyq4
	 8vzUmAuvP0abi5EBAXe9D1IGBBt57EGP2FK9Oq+qG537eSj2zu/qIlg5yABL9dqGtYXHT
	 p+dFZpuFV+tL36UV/aB9jmWtPr4N1ughIKjl1mKs3Ea2kf8dS3BeH4ug5AbuVodvubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=22MmI9a8QW5KdK8kaipNWxkjBriCGy7oE8TB16KIndo=;
	b=bSVCTBqOaxtLWPJnI1ZmxCj1SUK5U2uB0smSfTwsUqQzLmdh83+uJW+1dFSOsMBoNNxZ
	 25Zjh+Jmu9KHfidqIhqWt4ofGX5d9OaxJkygY7zaIRxh6TaaNuv+FOU9Iw1vXTJBDkaX+
	 Bzc77I1PZsarRL1OG1sZUSucQCTewCH+csngaGnOVm8FmBGM9ycedjrfw9rXA67n7MCTS
	 1vVDAh88BbxOk2rKqz2sLvOlHMvFFfwp9wKdEorYGz8JaRT5uoYWXWXpjQ4N+gi90S613
	 rrkXGZzu3G+IZ6pM2SbvZMqAndaPJmA2lo5qlNp2BVn2+QbZUXHy10RRTA2OP8KZACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTxJSUiy;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3166260A2624
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 00:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3166260A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTxJSUiy
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so5619690c88.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812161; x=1798416961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22MmI9a8QW5KdK8kaipNWxkjBriCGy7oE8TB16KIndo=;
        b=TTxJSUiyembcDsaKrjvrqDQqJbBGhJDHkDNaOcz+OZt/cJUgg41SvOKy9vM4yryyD5
         ZGZjLvnB7t8UPsznpsSmmwf7YvwMSVBUH0JKK9TL/XfJxtBP1ZmW/Cc2IcDX6GgAAlOF
         rt6W8jQzf1UJ2Y+ilax8t+T37AkIiLPsPsHpJIijagH80khSYdOlMp42Io7F9J2On0Vd
         GwaomHkx7k2bT7LflMNsUC+sNc+gpX72sNsBLWf11wb/4Uzk6Y3OO7N7U2C8Z8u3jcSi
         XnOmWAEsZFhQC4gU1zzfStQB0+UPivj3V1IjHBcheIM+AqIJK484Eug7djzZ3SrdMNWg
         5sPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812161; x=1798416961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=22MmI9a8QW5KdK8kaipNWxkjBriCGy7oE8TB16KIndo=;
        b=mWY5wbw8DmbUF8+7c1vMPvPVIr8O6SqQQDZShbANWE7s11rFv1b7o0YOYPk+41FZ4E
         XTAmTOw+kArpOXqQ3zRHytyvel+UbOogkAiRtExahfIzyZ8fNhCd9R9JbRI+0xw7emgh
         da/2U9isT6GaABDlHIm9LiRYDs3xtvBTrVb6VtwqP/lDCWvmQHU9o8uLXTcNWx2vtHV9
         GXiG+LWkX4MUP2yIvBFyT/8BlIuaXh1clyR2EOBkE2YxxAAGSpet+7gZQHa/xTM1AeU9
         eZAOu71veyUxHM/4QFUujTm7dy+kg3G/vIjq69EhgcTc03xt06znn5sg/IxFgvm0l8N0
         JI/A==
X-Forwarded-Encrypted: i=1; AL+hErEYqoZ/jQBqU9mm4lQb+8y9LKGtvLhxpeXCjXsQeEsCNF6Nt70HXv6rGdP0ANx0Lad0iDqWZgSY4549o47cKKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4iMWKe8pGWwDtESXZ4Y3hrFrdicHBYVZ96IhNQ8B9ixVk49F1
	1sFQisiijQmRqMDI/GIvPtHOnetXxzxdRWHDInFUZSB2f7W3BV7X2+2nrfixMBWb
X-Gm-Gg: AZFdTZcF7vTW5xgjaGzuHSfJIJuKbS+vzMTkQx9vCu4D869PmCZdEHqoCnQa+xl5Eix
	0swqsSvB5Sp8+1ndIkS02yQyPn080ywl/IpjRrNQLKplnaoAhS25WEpDrhqgSKz0PAXf2mZ6YEe
	0zmZNeqIRhvtB6tcthzRzfgZA6Q/LhObzLS6aZUMyI4HLJsNk+PVsyGP7gKvvLx+QFSBNRQayre
	RCIsmIqjtGNCJngIXFolJ/E/3zsx6yH/px0QjaGuaj+Vh24pocH6Hi2RLSnibU8R33s1FloSsoZ
	sh4HUxEuX9wqOo1u4S5robj2UrQsDgEan11wpReRLHIf5l0D2cQ9vhrHDupHfFfAuaAbQuaoXhP
	ogV94MqHK6C2gAfASDDQmyvk6ggP/6hXbwEB0cdTGo3Oow2rAJUDO+u+AMwZ1Kc0J/tuvBw0cNe
	+8q4KR2iwEugjtZ8ngLXbVJ6G0Q89zgiMwR+ii24aEKofqMVYW3NWh0cjERUHhVDQpy6CVcY0g3
	LY8nsCLtHit5RMCCdidBFgj4T+cyMFNPxmIxF/WR87IeSpWQKDC8J3s8GErIt1aNW6VNuB16sXt
	oKl5xWcMiUt4eOFHns13nBUVHYpxxr1tCOQLJcrTOcoMoFSOF5z1Ms3vNMiwzrbJR5RLCHlQRxL
	QmoTW5SsudCDXE2EFpmje0qZwU6IkTZkJ46HKfJp6fqCLoVuxgNYg48bTEKIflJr52ehpRaOJJT
	1xhnc=
X-Received: by 2002:a05:701a:c962:b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1c14f464045mr5388872c88.22.1797812161215;
        Sun, 20 Dec 2026 16:16:01 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:16:00 -0800 (PST)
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
Subject: [PATCH net v2 6/9] sctp: only abort the partial delivery a FORWARD TSN skips
Date: Sun, 20 Dec 2026 16:15:48 -0800
Message-ID: <20261221001551.3139473-7-austin.linux@gmail.com>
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

