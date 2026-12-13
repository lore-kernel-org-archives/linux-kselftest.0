Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196301;
	b=dKxxykXUctfBWNMUloRK9TMMHzD3v2pbiifopd2BuULQ/3GhSZcxRw1NEJZHcEDdqhtJ
	 MpxbG2z2x8IeGv4A8CSelCtPeziopRRiCFZJ/+Q8au9VXaT3VwJEVAIB6ygH88NiO4msu
	 HqVHIFHstyO4A/MWJZkT1ciam3bybW9qQ0cRR4Ys7rC6zrXaobDe+2QZWjGACVleciFoL
	 Wy9evUQgSGEufiUWt2wlpoJ8iQspSQn+wAXULbY+1dXv5SA9Lshp5smB41vEWlTBsLn9N
	 rZ31X6Pn2aAcMMsT1nbS4TjUPPvebgi/RhdxhmjNT8mL/Pg8QrDqIQ/cdsFdxEjkKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
	b=PcEQS51KwqNhoyiF2UQVspTlujzR6lkJpkf3ItJlrIiTcvinJO35UREH+3YQKh7YdLci
	 wLlml0FXRHf83oNUWF4PBUiIfFtpNaf4Ih724HaTmz1nzei8K1eQYmuUVLuWlRvti2TXp
	 hsjpGC3aV6cXxVhbJecV0YSNGLlwAO7ITMu0qjy1oqQRyszixneGWKBkmsVtgPpiE8fmR
	 Tx95P67rS1WD3FRiVk5wuBk9Le5uTA11vWGc1D/h5MudmDS9ea6hzynABDARLtfM3XUik
	 VWlnjz7qIo2XXJ1jcDtpn0sogv6GO6yIo6v/ZuSc9fyGIxbbV9jujyNzeUbX2A2GKig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A91606A339
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 21:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A91606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so4397414eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 13:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196300; x=1797801100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=il4KiKvsazOhrqA+NKMNR5lOurU1a6AWgZbZbksd/RPtMX8W+2cXwOPMt4n7OFrsZW
         xx7H2zQVdY84NUlwfMxd4Xp3ArFghqkyXzKtW8njR2Pv6L0g4D5Tmr8eSgq2jaOHnXrR
         depTbtXEY0JY9CKTsMcc7oZfdsiSGC+xvUvXmt+0eSzGcplbO0szzHpjZ9HGomWC2YX3
         J6owRDx/2mS+ikQrZYzd/isMWPPD7Y5G5Ph5QxOpJiOuj4y833VVuNY/ToxkElSQfxis
         t2F+vQ1MQiNk1YEtdDkvOi32kg+4/b92sGI4Ic+9LwWJddz5YiFAkJ1IxDlMWixB7cLu
         n5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196300; x=1797801100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=Q7gClR/bsEXjnYRxAdD4lDomNUX28DOLnNPKsW/NRA8+ZOzNtGYNycl59JFjErvVan
         dVtFNLzl+WFhoV2/maEjpoFxRHLxGAzAsSPTO3YFS4TU4lDvA6BzeIN9gMKjOpypA3U9
         rKZIzJuzrzR+e71wAX1IIyS7dyWG8rSlEVlAe9CQ/hPJj5mvvETOA+gKpY8p+k4f+F8G
         ai8K56L+ibLXlHQh41WKxwpG98GVujQQLpFmW1voGlokuyNwMxQCBiKrsqAeUITHpler
         4AmWff0TRRjz23OurEw4XncNQoTdoIPI8AkTixl+39VVm8dXePMBs21KkrFvNxh0cdri
         ruJg==
X-Forwarded-Encrypted: i=1; AL+hErFt7eJnKMUT4cWLHL5/x27OKwsdMpXBtao+pliBj2PV9oQ5iSAS+b+q6s5besayX8xc1b4O0ZVstCM/2kkuIGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxpKJOwSjWiwVxbZdWngCm99BBQvvBN/dg6P6Hayf5yaZHCe/h
	fpwaJKLlkNYnzMGlMIAiBfBMVDhE9XE2fBT3h2/TO1J933Y/x0qyQg4g
X-Gm-Gg: AZFdTZdoBYDtdUJSKumuVCMXAoiH7aRzSbtQofrp+WUXPjIirKHPG8he74DagLgDxZf
	M77eRRWQab1fT2TfhwUjG5dB2gWR4yX4Sv7yiqVR71aYE0ddXFwMTrBEcrNrsGMBfHuOofz85Sg
	A/59Lc17E6l2QVDWvRvdKbyz8ssVb7INYXGQVdwukvmhLjfUe4mWeHI0rh4iaW10KWxq9/Mgevx
	tNiyJfaV24H4mEijJmY4faCIr5mbRvmDAHKCndIbGRkjU5Azu6m+68dLM8cVjuUtie8A1bGrQiA
	Z6tf0GsWRV9/QGSWQseR+/r/2MmbQwkK9Y9fih8s7pWfg5w4CHmkM23UsY3VzYlLaopJ4u6jqpa
	P1H5sElRqgXdgmba6fkY4yMd4C2VrKHToQmU/7jYdyXXUahvdanpOBYa7/h0GcMqXa6fLEEBl9x
	ERjNKxeTWVtnuUVoq78Di6nakS4ffdcaw4Y0iloqOZds69CsvpjA8gzkC2d3EvonfLl2oNetNEo
	q9HRv4vk2jnTPSi45Kld54jZac4FA5CQtGJ5Ma/MMc+P0IUzbgkBlCByOonJb/nYA56tt+pB3uL
	Sjcf9o+C5q5A8Mvq5t2Y+wKZ7nJNBpuzW2WNGbT4OIfA7L/4DXCBomY+/hFk2ORJ85McP1jYpUC
	RhI/+jV3eCuZMy3o9yr+aKo09DcZF6P/A6eH4h7vHOgXJ9l1+Cc9//NRC
X-Received: by 2002:a05:7300:1486:b0:384:6487:b155 with SMTP id 5a478bee46e88-389f63ca50cmr6650518eec.29.1797196300263;
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:39 -0800 (PST)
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
Subject: [PATCH net 4/9] sctp: deliver the lobby first when partial delivery ends
Date: Sun, 13 Dec 2026 13:11:16 -0800
Message-ID: <20261213211121.1036527-5-austin.linux@gmail.com>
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

Messages on a stream with no partial delivery wait in the lobby during
partial delivery, after they've gone through ordering.  Complete messages
wait in the reassembly queue until it ends.

When it ends, sctp_ulpq_clear_pd() drains the reassembly queue before it
empties the lobby.  At that point ulpq->pd_mode is clear and sp->pd_mode
is not, so with fragment interleave on, sctp_ulpq_tail_event() puts the
drained messages directly on the receive queue.  They overtake the lobby:
later SSNs get delivered before earlier ones on the same stream, which
RFC 9260, Section 6.6 forbids.

Move the association's messages out of the lobby first: they all arrived
before what the drain delivers.  sp->pd_mode stays set for the drain as
before, so that it only starts partial delivery again if fragment
interleave allows that, and with it off, the drained messages still go
through the lobby.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large ordered messages over a
link with loss and reordering added by netem to a receiver with
SCTP_PARTIAL_DELIVERY_POINT set.  On an ARM64 board running 6.18.39-rt,
with SCTP unmodified, it reported messages delivered out of order on
ordered streams.  Some of that was the partial delivery start fixed
later in this series, but one stress case only stopped misordering with
this patch; a stock 6.12.121 kernel misorders 4 messages in each pass of
it.

The pd_lobby_first case of sctp_inject.sh, added later in this series,
reproduces this on net/main.  It fails without this patch and passes
with it.

Fixes: ef5d4cf2f9aa ("[SCTP]: Flush fragment queue when exiting partial delivery.")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 48 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index b3f9bf3d4c02..96ac3490065e 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -119,6 +119,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 }
 
 /* Add a new event for propagation to the ULP.  */
+/* Move @asoc's messages from the partial delivery lobby to the receive
+ * queue.  Returns whether there were any.
+ */
+static int sctp_pd_lobby_flush(struct sock *sk,
+			       struct sctp_association *asoc)
+{
+	struct sctp_sock *sp = sctp_sk(sk);
+	struct sctp_ulpevent *event;
+	struct sk_buff *skb, *tmp;
+	int ret = 0;
+
+	sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
+		event = sctp_skb2event(skb);
+		if (event->asoc == asoc) {
+			__skb_unlink(skb, &sp->pd_lobby);
+			__skb_queue_tail(&sk->sk_receive_queue, skb);
+			ret = 1;
+		}
+	}
+	return ret;
+}
+
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
  */
@@ -141,19 +163,8 @@ int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc)
 		 * associations that is exiting PD (all of its notifications
 		 * are posted here).
 		 */
-		if (!skb_queue_empty(&sp->pd_lobby) && asoc) {
-			struct sk_buff *skb, *tmp;
-			struct sctp_ulpevent *event;
-
-			sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
-				event = sctp_skb2event(skb);
-				if (event->asoc == asoc) {
-					__skb_unlink(skb, &sp->pd_lobby);
-					__skb_queue_tail(&sk->sk_receive_queue,
-							 skb);
-				}
-			}
-		}
+		if (asoc)
+			sctp_pd_lobby_flush(sk, asoc);
 	}
 
 	return 0;
@@ -171,9 +182,18 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
+	struct sctp_association *asoc = ulpq->asoc;
+	struct sock *sk = asoc->base.sk;
+	int ret;
+
 	ulpq->pd_mode = 0;
+
+	/* The lobby is already ordered and goes ahead of what the drain
+	 * delivers, which with fragment interleave on bypasses it.
+	 */
+	ret = sctp_pd_lobby_flush(sk, asoc);
 	sctp_ulpq_reasm_drain(ulpq);
-	return sctp_clear_pd(ulpq->asoc->base.sk, ulpq->asoc);
+	return sctp_clear_pd(sk, asoc) | ret;
 }
 
 int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
-- 
2.47.3

