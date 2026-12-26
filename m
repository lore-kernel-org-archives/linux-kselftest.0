Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326888;
	b=hOjaH6J7VBM+5wHkh0hkSAJwkL19ER3SYz/IOkPrX2JeIu5BXEwOSlEYkvmNdXHIoEhr
	 QJ5Ax2B4G2WDTKmuqis/AB8bkqtLzXq4WWnFtiut8znA0uzI0vKTrXBlh35en4ittJsr7
	 hObJuu3TgmnKQCJflT1nQ3thQ4ud0ZAKEryhdri3m3rjuYyH5FP/vJd3YchmnrrcnOeyU
	 +7JGaIeAa2NKJJ5JXCrXLhfzFmql7quMey9k42FUxdqbZPvT78GEYE5/Od7HbBJAcVHlu
	 tDoTJ0PNdiY8p0t9YnlLp0Uf9nU/7sOipyEin2wzh/IO7cb+HjF9UH2f7zeM9v5VnQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
	b=vEb9OSrbFfcweGp6qyFriOp93xl0fqiaXlKjMhcgLw65s6xZfVtdJeFTiHv886qHYbqs
	 16uEcHNitvDWPfCL9mVOX53i/Jf4LK2d7MgO9MYgJYPN3m4UsvcTziLc56Pl9DgctMTWc
	 j58It1EbQVoy34OlxfxgEIHlfm/d8OZmEYP36b/TpxsJwNe0zIen4gyy6YhK6d2oT93UZ
	 eqO+omATi6Z3bgh7dEqhid0wWMiot7l8fMAnsYAUG2dhueL4QNRqmpDzeoVHWHNSl5yPs
	 0oX/bMY+BLyI05bOGWRRcygUw8/wKkTHEwjBKAIr4Ab0oQhgrpa5Km9wtZ0wTNoQvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD8960A2622
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 23:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD8960A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso7854077eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326887; x=1798931687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=UWMJDLlhLnuiAY2LG7N1GWbwQBAowU9tHM7mOytkVggzEGK40ANdWoZcwza/Byu+Wc
         mtq0NSFH92KOgwJJgXfh8hZgjOeDy6cIYvqYolWeyGGcDUsYHK/lL48ttd+EX9Qkvre0
         Gzr65+eUAdlhnO55lEaWWGSSxgBIcGIS0etDRktlD3jJhF5FQnR+kFjy+Hfo+t5VqLtZ
         a0MpCRZPPJZYVzmI/58rqsZcPzFMHNPRRSAab6/EJxbNhZwOR7rg1cqVt7GfPn0W9bXf
         mh0bhMw+5rvef8fRy6MjyBxd7rugi8G4DJfwKZAeliyZ3uEB2BIQV8AYhkpUXOPW3wls
         hc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326887; x=1798931687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=fFnYFiXiSv51kkEHwkKMPyo3nbvFOjfkem5PoeyvreNqZGJjQfUrzeReafuYaauMBc
         jmJJCNGDk8wPeJhvaN2syz+6JU4KgPoajMlFZ4WtP9r/de7zL8tPGXqiZCLGTbJnE992
         VhhOrCOkrTVm1zyCPYA1w+1ymprlt+LBmU/uW6nzYIh+PXaQTWi4TRBn48o4GIMbHZDp
         K9DIg3F3vgUFAyTTZeGH6vzSmsInGl2vQWk8Uk+ux6cFl8EHKcp47dSy52zAy4z0NGw2
         W9DMZ0M/Xg6ZS6x/xXTSfGuITMtNu/tlh3MJMHVLbBLlEQR2Va++BqV1H9dY5AFTrTry
         0+PQ==
X-Forwarded-Encrypted: i=1; AL+hErEqg475U/gI2SLPfBNB55wRn4Nrwe4dX8/atJlJ4zpO3lYxrRzyeMA4P0C+wuv0Mmibj376c/8fWCWfjaPQtT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOCZeSq2foU8K9tPuwwM5pEkYiRtUyu6gqXD04/+wn8l7fECwf
	wBW1eq+fiZB6bn1UK9L68ne+9FV/sueN88+cf1cJwVRx1usecFZ5JK05
X-Gm-Gg: AZFdTZfb8j+pYmwjxw/hF248l3LbLVziYIqYgJN5YMazV8JNsRmfMlgS8ECLrFwiXK4
	1Nw6PmGiY7PxdEAH3FPHUJTy9gLOHcYhQbrPh/3xVK6uQBWHZZCtSk2Bicg9xyfp3cdnFkXhJ80
	9fEJcxuP9O/oesmDs9XhD6U34RZxb8ZfldZX57YO8h/LyZYKmfuIRHfbIIOla2SmidScDfOGwkQ
	MkCsed2uULRMmt6qO3T5NY5R0B1s3iL4R3OFS+Iv8wi10hoXfbp0mVwxEC83WifyIngqABMPpX0
	QSEngRtA6CPFiLsedGBb8PEaz9Z+TjyvX//7FlcR/LvK4WF9hSro99KMwQcCzxTZYt5wdnC4OXx
	NdIYyClhW9Zv7lYdwUHDI0cLai33WYndzI4jsb99ETp+GbIUmiMaKr042ulIJcl55GqWw3Bdu1L
	XfM1qstBkq9Hqdm+ONx7kGpd54ywJfLhySeL1qz3JBnR+VJb/jsALLVWLRKMsI5O9EHDKL5xq53
	SoaV5M/foHyGVYwRqn8fjX54cCZpliwBymYrkaS7M05JA3XfIr933h232oJ0jqdMhfsIRq+QmMo
	YPrOXY1QZ5MhSkY/Hun5Rex6X8Ev/RV1PWu24Lv5VhrB3620pWOI9jDM+7DOu8l6QbY0zEWH8L/
	3gm2IhaNNDNBh82HjPkZvr640xFEQ0tfWxY3YMsR1b5lze3jMHidXg0mPuNiTbmhKIGqWhf/mFZ
	5iKfG7mWnSTjFRq9i6gxU/V+Q=
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr22199188eec.15.1798326886765;
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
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
Subject: [PATCH net v3 06/10] sctp: end partial delivery when the association restarts
Date: Sat, 26 Dec 2026 15:14:33 -0800
Message-ID: <20261226231437.304988-7-austin.linux@gmail.com>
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

If the peer restarts the association while a message is in partial
delivery, the kernel stops delivering data to the application, unless
I-DATA is in use.  The association stays up and the kernel keeps
acknowledging new data, but recvmsg() never returns it.

In partial delivery, the kernel gives the application the first part of
a message before the rest has arrived.  Without I-DATA, it holds back
everything else the association receives until that message ends.  A
restart frees the rest of the message, but sctp_assoc_update() leaves
partial delivery on.  The message can then never end, so:
 - Whole messages and notifications, including the one for the restart,
   stay in the partial delivery lobby.  Fragmented messages stay in the
   reassembly queue.
 - With fragment interleave off, the default, messages from every other
   association on the socket are held in the lobby too.
 - The held data uses up the receive window, so in the end the peer
   can't send either.
 - Only a FORWARD TSN ends it, and a peer only sends one if it uses
   PR-SCTP and abandons a message.

With I-DATA, the kernel still delivers new messages.  But it never tells
the application that the rest of the partly delivered message won't
come.

Fix it by ending partial delivery when the restart flushes the queues.
The abort_pd operation does that, and sends the application
SCTP_PARTIAL_DELIVERY_ABORTED.  For I-DATA the event names the message,
so call it before sctp_stream_clear() resets the streams.

Sashiko's review of v2 of this series led to this.  It noticed that
"sctp: only abort the partial delivery a FORWARD TSN skips", later in
this series, stops a FORWARD TSN from ending this state.

The restart_ends_pd and restart_ends_pd_idata cases of sctp_inject.sh,
added later in this series, reproduce this on net/main.  Without this
patch, the kernel delivers nothing after the restart in restart_ends_pd,
and doesn't send SCTP_PARTIAL_DELIVERY_ABORTED in either case.  With it,
both pass.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/associola.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index c5d520c8d799..0c9e0740bdbc 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1135,17 +1135,22 @@ int sctp_assoc_update(struct sctp_association *asoc,
 		asoc->ctsn_ack_point = new->ctsn_ack_point;
 		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
 
-		/* Reinitialize SSN for both local streams
-		 * and peer's streams.
-		 */
-		sctp_stream_clear(&asoc->stream);
-
 		/* Flush the ULP reassembly and ordered queue.
 		 * Any data there will now be stale and will
 		 * cause problems.
 		 */
 		sctp_ulpq_flush(&asoc->ulpq);
 
+		/* That frees the rest of a message in partial delivery.
+		 * End it, before the streams forget which message it was.
+		 */
+		asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);
+
+		/* Reinitialize SSN for both local streams
+		 * and peer's streams.
+		 */
+		sctp_stream_clear(&asoc->stream);
+
 		/* reset the overall association error count so
 		 * that the restarted association doesn't get torn
 		 * down on the next retransmission timer.
-- 
2.47.3

