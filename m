Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651686;
	b=Q46vrdcvk39y9Ajy+yFpN8cqQerHtHouS9/JjUWmUIhyMRx0/FDwMPPnQpflJltjhaO2
	 TCpEAzEOkee8Aqe6wHyUuY0WyEPQamDEf/tIg4QOmkOXmp9rc6wVn1yYonVYk9kZoGzjM
	 8kbWUWnl/K16Cvep4PRRJf+GWUOdL3hxrg3VJu2WjXTL40eWTzwKVcmKrR4Av0FCJ9+ej
	 v5jXDw4E3FVbN5T+lXWWm0qr2O8HwLsURZ44ZYfAfKfxmsqWxJAA322meazKex7Nc7Rei
	 QszhC9wmirxTsL1h4/9YV3KwUhV0hbUPYTRsWlb7L5l9/Do0MJhf4HR2YlRaSAaax4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
	b=2Xln9Rb7DAz6jwyRlaYSU/i/MgAjrmIkX8fD8hI/9LumyigjcZeA9rVNaos3AThrHejT
	 JJa5dzVW2Z8p2nrGD+DmTRQea1bgUbixHfG6Xg8VJ05Z9JDsdfMrHVaM7v5CUfve7cKU5
	 I4l4j26bMVg9gAKFRlmZdYA/NlihJ4Ro4RFOPaIp3+7IDer/MAhi77NNj9TGHm5QNG7iX
	 HjgtbnSEYAsF27qxA3tW06gbGoKz3O9gRoDDBNl9jjBeycRq2VoDej2Zn+4X89s7n7WI1
	 5DAsHd8q86/jlV+sgAN0IbqYtPDHVu5fgeV0q34mp/7jmGGcNHRd379kb7RZkMF3+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B24606A689
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B24606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3117393a91.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651685; x=1799256485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=Tl7gCuPrmBsbda0gGSQEZf3aUmlR5jylsK5wZoKdjDoiIqivnDtM6n6TPpF65wmay2
         +pnyJJVGN4wj3QzVwRLTG2w7L+RoDmlmUOdDz32I4SJrh4jobaQUHCEDbR7wyUaLnidv
         qrgTeQYii4/5vxsgDZQGtvwTbbx6CPgv66VQZbeWoQGq+qEG3iYKLWGSUWquIa/VjeFj
         1Q8ZBkGIKoqbTWVdnXwaJlus3mhlpwvSF1zKTpdeI8BOJMCyYi3hVrxftHDNHpKfyeBh
         KH5Vte6GQVa5beI4zKOh5ye0uHFBIPDYQvA9KgJaTGluPagYGna5SHE2kwK5EjZwB4Xu
         7ZGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651685; x=1799256485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=2GxrZpbRLWbuNRrvxbpqL1z4BFxg2F0qtMR1Xpy10/IvyA5HbXtltMgOrQnznZ0rtG
         mzgYJB4MsXV1cg7072die4PnMt5BhdeLDxhjpUuiexbd5Fn3CZfDN4eh/0QLhVOZZ3WY
         cD/aQj+yJJSguVs+NkuUJgCu3N6Yk0GwmOD1S/BEuaxyENkGD0h0tsJZOd7bSz5N4gGt
         hzmC04l1a/Gj1kCBX3nPTMBuNvgl079hyGkaD6FtAuaEO7Qdb4YINVpXsWf7wYPvesuX
         zprHfXyqvduhO7P3CYNUsjI1OgF9VN7uu+B5JlG4wGcR6gSTdQTahtUK5tHSCRHz/WsL
         5l8A==
X-Forwarded-Encrypted: i=1; AL+hErEYbu1uPT7hqUw1gPMC/jqsTcMo+L8uXu8sLrmaQGotOmjxTcadEIjeYzjGJls49sbh3vTOtzUtEAR5PFDkikA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNUZ3qjM864yXYdvm99zh6YHKFBRPW5ORXFcrb7fQ5DXMifU76
	0dJVzjIALOdvVPm+PXXv0hX5HccyFa+ZswuB3sshoxRmoz/bcHHxPxq7
X-Gm-Gg: AZFdTZfb6fJPzsHzM1994iNSS69ME1QmNA7Wl89TpIAjBuR4s9btkLeKu4KH0psMKXO
	XJtLO+IA3fZNP36WL/bd8L50XAiAhhBt6wRNBDYxFmeqU4sLea/MvLhISUwyGRCB8qzt9bcHInv
	aEsHcIpo1rXCIMxwV7qkOQ55ZFABPUKHEllyUuym992dlvot9qColtalla6aG6JLghB96PT8dsg
	d4K51O+IP/YZKvBztLeKukSNLWrNQRFlxmV5yGkGovw6/SPH2DcM3aYiKsDsOIjBgclmN2RCBGz
	MEE+kupu5RkLBj0+ZH2mIh7M2pkhPZg+7Pa6azQ3MNJA68RgmPxl07DSxc7rezwDTrNJjKTXmEy
	s8AWKYTY5s8u0aesib8L1//zH7pQLqPcmZlZURHT41y4mGdNR1ttJxzjaW5Fl/ZuPEUvF0EkQwv
	NimD5og0dmkVzWuSlzUz3EVtHsIjHnelNz6h8TZF6onbZMtuX4jFfTSB4g8H62Kom5tboTCEWG5
	XRP1tpMxpM2YRQG5SVzU4h/DRBRCeDTyXCxBPC3l8GCv0lqpcfOxBt+WFXgFxmgfzoSoQHLs+Ue
	5v+pvskeIc6wR2VZqv3YGkteZM61ZhgkAN5/W1KO2W0D7Eb0YpuT
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr21757249a91.7.1798651685017;
        Wed, 30 Dec 2026 09:28:05 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:28:04 -0800 (PST)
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
Subject: [PATCH net v2 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:51 +0000
Message-ID: <20261230172752.26618-2-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230172752.26618-1-w453y.me@gmail.com>
References: <20261230172752.26618-1-w453y.me@gmail.com>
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

Start the shutdown in this state too. The state of a TCP-style socket is
not enough here: the peer's SHUTDOWN moves it to CLOSING, even if it has
not been closed. Check sk_shutdown as well for these.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f9753..141bfd78cc 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1985,12 +1985,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
 	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     sctp_state(asoc, SHUTDOWN_SENT) ||
+	     (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	      (!sctp_style(asoc->base.sk, TCP) ||
+	       asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) &&
 	    (sctp_sstate(asoc->base.sk, CLOSING) ||
 	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. The peer's SHUTDOWN moves a
+		 * TCP-style socket to CLOSING too: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

