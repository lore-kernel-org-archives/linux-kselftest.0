Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326884;
	b=ve/mPkcIFzMceXb+tFUlYdZXjN6FkWjyV+f3spO+P+27Qq2vzk1FqbY6Qr1AhjZ1QhAm
	 n5/AauBKy+Hd0dHkhy1nkOTmSd2C6qGL2UwOJhq7T9OfqTmBBPuY6mF0uSbUnBdB6X+n0
	 P5XktWK5XCyA9cCKchu31sAnHjVKs1z1Dy4RflQdUx0V4vjVExZUFbBaZccdr7P3Pl9eB
	 5zj327GgVGoiW/a2AQmGHt7V7Hpxtb+svqv1bjCE/4Yno9wLMKwnpbTFu/0YkAHLwEM7r
	 os1tnLig7wmEAgctt4fcttAep65srOwVTfCatLAQ7c+joXwNlnzsNJ+ekuXjabB7xgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
	b=Vp2pYBCXngiPa7Zx6CYXrPMMyvQVM0iT3skwKfTKlWxhdkHWC34cntVRpL4tCXHLLbmQ
	 l3JmcE/N/aYcakMs2NYHOyZB2hllRbuCuaxvIm1KowhEi90SN7oaR+SBGPIQ9BLg7j5Pv
	 gD0+o8rBSXODaoENJvbp5TPMCA+g26fXHXfkDelIkOkUQU9XEA8bY5kCqxexS9vbkoYaL
	 0C3PIqaGB06bMsSMR8zoD2znL1MNCG1WOXv3BDlE0IMBNgeN9Ufwz43Bx7c7L9e21nYw6
	 6Tsk+LyBXSPbFDyEFq3+5LqkGk0icHpW2Ix7wsnJSp1qaLPbCMmScsd3Zbdg3yp5AdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApN6xA1I;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE21E606A685
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 23:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE21E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApN6xA1I
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10074790eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326883; x=1798931683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
        b=ApN6xA1I+CA0mJc3n6M6ck72gf6nDoioDOoILyXoSZJG+/CoSwZMIEvEhIoHgLwMJu
         wn+8SW59LAIizby/1Sg/IsObKuVOheu1A8UMuDNVizQJgZgr7iCFIdMeFkyID+M7J464
         a8kJCF+VQPJrxVMl0IlqHEWk/92+8N3EvuVNzlJIvz4o1SrOgmp7eNyQ8TABs5nPQy1l
         xhrwCyySGKbvAVEdgYDQBXTlRW9O5Z1TTNaKsj4IYYyee9ilHYiK33XpC2LK9jk05bq1
         6e+DtWOabuO9+5s/hB9CweQHz1h8Y1hirY+UxyUvb65GTxmGjjYw/wLip38shHLDdSiE
         t9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326883; x=1798931683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
        b=oSMtK8UAfxSgjjWUWqQRBypO66GslV8Z0d4e13aZk1Q6D8RYapXaqLgUf3CxMxrLTA
         6mVb73Gai9Q+zq8pUrQuA8dfbZF/4uvL7A+eyU8faHOCHw3665FFnHHYJ0z1Al9CY8tm
         RAFTPlAT7BjCc2jz8MkpMT5HiqmGW5lK6F42DNutjUPCRE4+ll9+6bZrY3gedD+yRdtL
         eI8zEFcXASUgTr1WMNwgpTSwt04AGlnnYgP/GajmcK6vVKX9jnSbypL5Cp5/UDKfoj7M
         HuKTQJ0u5WvUsqzT+XvV7XrovdXMuUQn8xG5fwBQGwTcD6xQUSHnCsNZ9TY9/Gb1qgxI
         wTZQ==
X-Forwarded-Encrypted: i=1; AL+hErHlmXyy75eTuwsAKUDHgvG4OIs6V4c1PzvSfbAF1EWJyZiCLjCwV+/W27hdVdett75rBuX0f2SbplEvXdiijmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeaEznbUTBdp7APiVBZmX/stGqAlolF4HQkdoV77zbL64BTXUt
	9HefBQQKHD2rZj2pmcwEOGvnz70yr4j0d/vXF6mvhdEgStDj+ZYdgLC9
X-Gm-Gg: AZFdTZfoHUnTGdlEO7ntNuw3NM9G5SB68mBjOoH9GuJlv7WeCG3X2dg9xk+PGijtZJb
	O8BDlYLXgo3ld0nqPcZQoClDwr4yAhc8j08fKP+O7mA2xJmQiWhrnZZ1zzT3J0LtNhw7y5ylSWQ
	lX6ENqEF/lsFAjbQDculAGp47yr2pkZSeitvOTs9EX2Nb5Hik4y7J2iawMqG/Z8jK0bREZys9WW
	ez5DrjxzzoUAemq2zjO5QO8Hb5qwZ4liCgEz+9FDc8B6wiFJe6dv7D16l2EUcYJ+ZPMJDeK4zZW
	dIK94SKWrvHd1mXCTjYwCDiQomdN+hrNgGNAO9wvBcd3AdUrD8Bn7YV02DGi8mafx3yK0h4mxyf
	lUQlXJs7T0oKGbTpImWPbwvOTuEda0pzqIB1yB+2pynAW0kMW5/Tc79gSDK31TuAP5BQt8dZTsL
	kndi4hfHFu/luAvaR1zpWSG62izAgP23x0RPIFPXEO7oVXnmFJpd7OJyn5fJWmqRbc5VrxqiqTO
	aDdM4pErJMjk+riFxtgD3ClY7Fiwbqsnbp/eMTxm97lzvfQTYSnvh8lU+ZfXLR0X+XGBAEg45zf
	UVC8Hk5LvAbSpwqEaLWkrOfn8BjAvyVe10x7udZLen4/1XUpOUGmksotNXCZDelS+4dZ6deB2ny
	ngdd/1Vo5IaH6aFfHgzT9NfrUUClBB/qPpYIefhWlnYG+IqQM4RxGWfPdOhz/9oIcrprBnYOGgy
	b2Bw==
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr25109403eec.3.1798326882964;
        Sat, 26 Dec 2026 15:14:42 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:42 -0800 (PST)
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
Subject: [PATCH net v3 02/10] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sat, 26 Dec 2026 15:14:29 -0800
Message-ID: <20261226231437.304988-3-austin.linux@gmail.com>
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
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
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

