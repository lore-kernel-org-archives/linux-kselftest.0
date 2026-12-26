Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326886;
	b=hp8zkunwlm1oFOr3taeBAhbi9+D40mM8rK5JhbtJF7e9zieb3G+a8UYE/aqAfvWnLNqq
	 FyKoNR2NQbh9tdGlvbj6TWmJOeVqFdlbDibs3alTGLWr3EwulTvsEQeTrLhf+L37GQvk7
	 qJhQrXAkRfUf373YaQO/DvqRw97jxaDlUXUEmLQfwY5X4FX3dxm253Badix0uEKGx8AIO
	 cOV6YaXpQyoGidg8ojLSRzqlkUAGWnHghnEjKkwOFy3mRZh+7kLSXTVNE95VLcPcBWY+4
	 Xmz0ehNoX7xXViptaru1P1/GYd/vlhUfqWRZLPegU/7tN5Y1uOR/UsagwmIJgLZRf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
	b=RkbelWmayJHaB7E/PT4Bf22Eew8pSIvDtS1gPGM6zxKiQZC7FkIXdU4snvsTBkYVC1Si
	 CoBtjU6+QyTg4h5TTmEBTtFhVzEiJQfgOPoHXWj+4/Zk+9O9HlSifE6jqEmJrxFrhhHV+
	 8VCp8tfO1gZAT2lYdI1Lic4BxfMH9/l4aYnaAv6OKFd5nEZ70xadG/u9TnQP01gpxuJ25
	 d6KzTBun6FtoiO/AjdyCQIJan6FvRAbGy4OYqUMzT5f/Bc/OknwkW5Tcq6Euv4L1iYdKC
	 cxY9Vr+aLS5kTix65gkD7jTdQqYHRP5frGT5/MO94YYwS0SOMe5nCKVcIjLnHYz77KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1FB606A6A8
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 23:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1FB606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4503067eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326885; x=1798931685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=ng6UWe0J42Gf2u944ObuCCfy8ufEEtjWgCxwghmyD/GQvXGULOnhh2US8GyCkl1b8F
         F+CW3NdzZ8zMXqFwc4ULbRvCQgzX2i2MAmDeGVXOsVtI6nv+SqU4q1Z9FrfGiiWT7QLy
         JoPgK95+I8Jy6ftjoYVyoaWTEveehqUEEM8KR0b448RD++1Sb8hg/ZYxVk7Y1qhysMHn
         W2RAOi9S9z4NWiOBSjo2ClyRFD6x6pnEiQ+I24O7MbaSGPn/TlBr38a3Z0FgihwIs5jR
         vgaD6d7aESkFcw2d4Zay8tKsNEUF39OLEgRAY2jf0BQhfPcHL31f1JUCddOYdJueQnAm
         rb3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326885; x=1798931685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=YNo5lGEzcNDNL1dCWh+1H0TrmAT+vpzMllJ5xLFRI2jkNHmSiDsgYplVQiGLrA2cH3
         OOyOzJIDMC9CR1U3K7eBABMhImA1DNxz2AwdfOaUo96yyEOJFi0CLqjO6S6GovORxx/s
         8bn7+JO32wo6zl0ly6yR0B8VyUenwpm5HczFKhWCcwP3N7RhMs4diUn0jO2if8M4HvTL
         BBRinBi/t9kUd1lEWC2UHCYg0u4iCTe2RF5MruH8bIFrInKTSOn0gex3Q7z+AOv0WZAu
         B+nxyzpJMzYNNYabHaKBwV9nP3aKfdxdI/5rZcetkKtfCa022lSzQPqpETvsc7CO5gkj
         ui9Q==
X-Forwarded-Encrypted: i=1; AL+hErF7DZ4/WsREoSqaXNw4NiNSKf8USBBC4pZqe1vD2fqSjIHrNkdpc44EJefRhfrC920RWo09uhJtRGCAIvuEvTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMbDAKH9oezEY+0YufJ74wuMmEJ5xVowvcdJY+hrOSsSJqS9Rs
	wgJSRswcVURgT3jedfeoAANSR6YvOgN6nBQCtMAKZv//JHi54J/2nsRu
X-Gm-Gg: AZFdTZe8bhoHeM1471HlXIPwfPt/mhyAQNWiOKycJV/31TATVQ4OIx5g2/MpZ1jtwvI
	6qG7n++zeN6FDUyKGgwuQLnLNRMmHjE0EI/iEUWW6qVAmqPGr33ldOUzwWVvvJ3nEfVpIfXQ2FM
	XtImx2/sdSSZ7HXNvmCy/iW48t53jr1NJ0U+KicfRz/Fs3w2ZE0WOv4J8cbxOzzsHJ1UD359Cae
	FHtlhYByHQJDtrQLeu4PDbU1OExbL5O+7Xa0mguTqcnkUO1AHq4yrMwL09q/z+0Cga4z3FHq6dd
	2ECRi6sO85HCYm9XimjS/s0tKzMMl3OZBKpQb0K5xwrpZChMIzvzUYSDV7G6dfNLM7Q0TlFJHoS
	XVE/cVATk1Tk9IS77P9dzc2mb+yZuOFuQlLp9ypKILkYawnpivI3CZ1DFpENIr1wZ9sCST9dAyh
	FTyzR7nuUlLpD6fqPWQ2FQllGpT9r5qMOETy/sO2Ga+NQl6NhaUphuJH/YVNTCODvOpo3l7/ezu
	rugngHjShrf53TUh4e+sbXV+Y5PVhqSRppjrg1086Y4rwUvCZKvvqoeQaGamzhL/Qz8r7TpmW1d
	If/sa7dOLQbnJcDCNA+toVbxeRdPTfZc+GEZgRF6YLwYvJCqyBMbJ3Gnmj9UowWWUxfcEix7d0S
	76PYEiPSOBW4fGoyuCf4K9zyDg/P4ZjrQ+ntLygKHQ+aaTj24hF2RwWB3GtJW4goD0R5qf5GSWB
	r5mg==
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr17367426eec.26.1798326884762;
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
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
Subject: [PATCH net v3 04/10] sctp: deliver the lobby first when partial delivery ends
Date: Sat, 26 Dec 2026 15:14:31 -0800
Message-ID: <20261226231437.304988-5-austin.linux@gmail.com>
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
through the lobby.  And when other associations are still in partial
delivery, have sctp_clear_pd() report the messages it moves out of the
lobby, so that sctp_ulpq_abort_pd() wakes the reader for them.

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
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 48 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 04c2c56fcd98..968d73725cce 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -118,6 +118,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 	return event_eor;
 }
 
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
 /* Add a new event for propagation to the ULP.  */
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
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
+			return sctp_pd_lobby_flush(sk, asoc);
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

