Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392187;
	b=cLowcSzpva97E7phfPmDkA4BY0PpW//Fts4aUVI/+1PusGu2ENbJgbX7vVA2ibScNdPR
	 gOveKoWooGvFpaie0ow5NdJH+WKhZYAYUEqXTboxNIOOXlm3/1BMd0dCG2hg/M9EhOT/U
	 mAwv2NHqQSGhX15ufgL42scQ6+0d4qAQA5fCOwkSbr3nMyhb3MlhfzdfrnKXhGNU3Jgbh
	 lT1KYxCLuBLzV05OIL+Cdt/xWoPropLPcM86MSFjyB/0D0iis86hLd0nM0guhhAs3g6a/
	 SeIWewVCmc2slH8EWjgtq3RdYhw8v9eDWXfVISkmj6bfu0jgThHpJAu5/53w5cfxwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
	b=LZ7377g3iaYV3jypZkjtt01bYbD5QL2idgo3Zvo9d+GSm1sTZ+9WH2VZ7U8+xYOX7chP
	 NYmlKoxC4ESpb91EfH8StJCoK8LLxPl4NvmT13DsGFetweyGHHWCCnvqgK7Wwb3HgDQO4
	 clGlnHUue/Cw8YfXHwHPCFKtMAvwF4Dff7Rwxe3A0MZoB5XoHNEHzlcCaD2AEGeRuW83p
	 5XWNadkY7tr2XzPvTqdnlcVKv5GeRm5x7Wma1DMSN/I9izW9fEwx8J7hwn3TyRPKp4k4J
	 HkcrBZ/HafvLQy1mPuw+xu+m5LdJgf3xfsS4JdM0L1vLuY/k9W2nZ/xxIjj0fmG5Kqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5D0606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so2156144b3a.2
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392186; x=1798996986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=p8C5C6ps42Gwn4cTiz+GqpDMWWwvX/Sk4gZyc5/B8F+zNartGnYzJgFqMjudD7XhrR
         XGpBVzUT8aT6rNFfOGU/pVgyRGcqyWl+U5NNab+QFmOrYawkO3Y/uspmq7y+8kNghHO/
         8Z4T7DF9edfPwUXKWmx8Jt+tsIo3icPPi8woqtrC6/xayij7cmVPA3OcfgpM7qV0OHk/
         IWLlDy81SJ5JC34Ut+bMAUy4fArDOBWuAJwmIvzAOovcwDLeSpO1mTD/BqU6NVXtubS1
         czFrUvJ3M4l0l/uBv3poX4TyIBvCw2aOzaXOVei1drmJV9/LMhAh3PKNCNLjfd0WT59Y
         FNEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392186; x=1798996986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=dBsIIW51+QCO79XJdZ30Q86X3MaIecvWYnh55FO/U1gFOa9K7HxHRelyPnUqRDsio+
         pdoAzbv3Wc3AHx/8/Pq+e/CoKG15oJvqDgyLIKJWt5dYmlmkWrlIB5xX7cF0u9CECU6Z
         BJUQ+p4qVZnJ7f3guVJoJ++sEQFoxJOOC6hxLTG/8Sy5YoHGJnilvVsXNQfqfBqPis7K
         oj2ojUd0z9cvuWsgVsmR8iMTfJkIIrLPGYNtSP9r1t3lyQZWn3XvO/rs/kl3kdec3NWZ
         fnQRcb6HqZSK6Rby6HSEQCEYzCNjiKz0QVYs7F8c//zwR46s4V99vZgOgG6+35Ze41R/
         axiw==
X-Forwarded-Encrypted: i=1; AL+hErHx+RJVimYN6DWuDcTP8ma4KwU9nwgcf+iqGiJd12jXQ97bDIEJVJi8vOJoM8NqkiXGoNE2OPw75txL74op3Lo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutE6qCnMTONwXjMqLA1BoMsdgtyxosGR7WTh0AoiWDle5PZlf
	5BFx2XYFZq4tKt1qdp6dkLnwDeZdUQwEbKy+BQ0X2Waws70g4quERVdNpTErebCZ5C4=
X-Gm-Gg: AZFdTZeYt0kAK+nPAGFWZijWfVWYOsqms5XmNJGW6mPbmXYu9RsfsS4YgE8uDJ4q86x
	3IvK6CJfxQrilM2/IUZD9elN9ReksFggr2KJLAWXye2Cs2UQ5VsoCrsNzX+xJ7t5dfF3QoFvKeH
	k9JwicjS1z27S05s7fTvBQ3d0WMHAr26hVURMTOCBKnyZxyO3EfcOkr1/dKQBGLYGjcWFvkMmlb
	k+f1HU23Wz4RypzqKjsIQVYJjlXpQPYWuATgrJ/8h1QcHmonzJmhorN35RPZalCI9dIH47nzqse
	soe88NodXemn92D1ULfiw4E5BL1iIFNWhS/sh8ABzEPgPwDx5r11039YiryFveDagxnBLx2MTKD
	ZYfloimBomrhws/FfrYk/x/+0TiCD+ab0UoSihhPrqb9Fl3d/Hx6NwX8JLjxvdI/jb2qWJvWnfq
	yWe9RTZjE/jhV1QTdmjblGCVF5Lgc3/wkDrB7jYkhtA/ps/cziIRAHzm2GL49glPASw4PEluIDk
	EfF1yWL8yFmrl4KNJpKhsB1AUOuCmcAEenO7cDaE9qb+HkBr2+ag1t/g3TjZLGXlY8h4zUqZTSB
	vRQnKUuWTmFWvaDkNoERcH1IkJjIr25HT4WOrB5Ldk5ISLXpbZUm
X-Received: by 2002:a17:90b:1847:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3bbbaeb5620mr13039014a91.6.1798392186017;
        Sun, 27 Dec 2026 09:23:06 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:05 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Sun, 27 Dec 2026 17:22:52 +0000
Message-ID: <20261227172253.4105668-2-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227172253.4105668-1-w453y.me@gmail.com>
References: <20261227172253.4105668-1-w453y.me@gmail.com>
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

When a peer restarts an association whose socket has been closed,
sctp_sf_do_dupcook_a() starts the shutdown again, so that the
association doesn't go back to ESTABLISHED with nobody to use it. But
this is only done in SHUTDOWN-PENDING and SHUTDOWN-SENT states.

In SHUTDOWN-RECEIVED state, e.g. if the peer's SHUTDOWN came while some
data was still not acknowledged, the association is moved to
ESTABLISHED: the peer can connect to a closed socket, and the
association stays there as long as the peer keeps it. The socket is then
released in the wrong state:

  IPv4: Attempt to release TCP socket in state 8 000000004656e14f

Start the shutdown in this state too. The state of the socket cannot be
used here: the peer's SHUTDOWN moves it to CLOSING, even if it has not
been closed. Check sk_shutdown instead.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f975..5b60c96a8 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1984,13 +1984,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 		goto nomem_ev;
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
-	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
-	    (sctp_sstate(asoc->base.sk, CLOSING) ||
-	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
+	if (((sctp_state(asoc, SHUTDOWN_PENDING) ||
+	      sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     (sctp_sstate(asoc->base.sk, CLOSING) ||
+	      sock_flag(asoc->base.sk, SOCK_DEAD))) ||
+	    (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	     (asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. In SHUTDOWN_RECEIVED state,
+		 * CLOSING can be the peer's doing: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

