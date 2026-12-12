Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089048;
	b=xLkLplhOHDWwRFzuOiUvmlLuh1NUbK/1swf+5M2wsx9hLlDvPzafGv8H+Mc+yAauxUwg
	 6xuwA2GM5WdRRUum3VoyTDm2QRVoUNCjN/KVz1pFNysq0TpBgq3CiArKOdY0C38sgIp7s
	 IDp2iQBTeLcGUzrn1YuJqfPgI42DDA8QilYMRJQrFeL5MmjeuIJxhBnq+maGDpIYmzX9L
	 o09fu2W0rCCHakiPKNTNddY+m4IO/4lUXtEITiE1AdGXF5dOZ+9wUWkG3kXP++Ii296Q5
	 hhdfmwmh/T0fTPbOmhYqp5viS2eztLrTa0sHW/7HDWVCsjL0Wk6TD3KrroLOnomPqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
	b=nBL3Mzb+0k20WgZag9pyGPmblilNNOFpn15RXzR437/crLxU6KmUCypdnnBlmE4uFbf9
	 JF9RVAcXlL3f3uQZledaXZwkaRKmBLqGqe8Bk6GtnBCV5tkiKsvyd2xHoITjEE640Rz4y
	 qWS0jt+DXBfaTuLptkQ6PiltiLwOubC1jcCjSULbzFYzfHk86Kr88Md4CZ2Mt6mzOARza
	 UZCixOBgRxMok1aW45JZkGuR+/VYP1JL8nY7ZOK2q/1CusaTy12GlndbxXD/07ITHbeB/
	 x+fzCpH0IkEOXtS60pTxwoDj/j+XnYy7Y1VWKQySVAI+4HxGko0PSd5vtY9KqE7HHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1824B606A684
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 15:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1824B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so314351066b.1
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 07:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089046; x=1797693846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=TtBKKLvA43KqyW652WD6IBWqZBVvTG3f8bL0+TPi9+/Acyqp9hvK/4dbMLokee0pS3
         3ZUnc9C+8zhzzx2sv9rka/dIOHa12cOoI2JEwbTnzrIl1EbQBVJMvFih7QDj/NUgJVzH
         Y/uzXY/bmfHUYOwjwlaKBYTYhj/bvaSztcQDZfhZYG4dM/7OtpbEzm63YYGzEp6CaS+F
         7dKatRakRgd9q1+UbEImB4ACbDA4Kgx/eUu5BNmivMvhUR2mn2aywlQ3gnW2BWVavjOq
         Qg7HQ4jz4tgGK7wQak+A2osDNU0n6gUVM1wXUIRzyKedKIrouLoKxXTYfHAYlLidG3qQ
         2OUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089046; x=1797693846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=atCmWguN/YQ9rOTqUg7wSY2gXOSv20eUobAH2At2mg7X73zPQAf2vhBTz8mVYBmp8y
         AaQ6AyM9s7953QYC9zJksb79L1KUSMNHFLH+AsHDwTB7UxzQu1rv0Ja73OLCTgxbt1/M
         8XpBsG/XnjhlJSb0LMFmN1J0CHGNLpXoOk+z12nXM/cUWd3UgNlmR/brSXpfdNdegXTt
         RVCbcJ19urMpnaMwrDq7miu55Qtg1vnckni/TWkpAhuZyX2dB83v8iN8ogSbTj3+6zJE
         QdCx0jB3lwFnzoXVZUNSifEpConAHLEIy3WM1zYDMuqjq4iyDreCrnbGorxHjfAuSvDH
         Oi5w==
X-Forwarded-Encrypted: i=1; AL+hErGv5RuoZMah5fkV2k/RJDNZHuyaXycsHoiURuBhCsxXR1i2rGp6tcEixsWcxogjKCNO45eMeObES5D2PIv4RJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CZIt/dXZUA7D8go1yEJuU7JCxiZb4L2NYsiC/gUr2T4oMnw8T
	evCPDXx++y4aMjsXBB/x3SR2idzUMXWekXsHaFjaOODZJOWU+fOI22BLGFKT9Jgeag==
X-Gm-Gg: AZFdTZckSuTclUVyWQtke6IGnmocVWrrnowDwDTxZX9kd+Mc4YNXQLppQEMYpLKAvcV
	mJv8RzU4Yy+Mq0Y5arQ50Qb4aG6yony/76HtlnqVn0VL7EMc8vedKL+pkCGK/YN8y3AZlYw9ddL
	rFHSeNsgxwIxztozbiqLaU9rbNYJcYpVJM0iY8bAfe3EH8pR8UvOHkm/YKqEdpGcrBdFWdXYHrR
	ZEQCpu3AkrAOnYWebCJTV4fa0GCjvDiPagV2JUV3Ut1n2RQ61F7GjEpjN0m1q85PDGk0fSvgFdR
	A6bkuGmrLi7uar2Wq9Grx6jIchSDhacfss2G3cCRzPnUJLyCUF/JPyt1QTRnNEPhf5jhy7e4Cl2
	1qBCpvSp2V5wrZv8dpRZy8QVCG2pDhvXPdGg8XDfTM6RyZ/NNLpt0I6rOsgjGAXx52ZyAGurnQR
	CFxea16LJaqJsujPR/TRcnpyhB5N8WNlyyMTnYVZ6pHo7MnCZr6wRbRHjKMiHUnkFWAZ8Q/8YLN
	+Tl8tyr+6xp3UVB5k1x7FbhPxSiauwu7OZc43r1bvWYPsU0bcZyLHF0/+reTsO/0psnPrGvXlu6
	YIw/k8diE2KUa2bZ69KW5onfOmwx/8Yiom+Jc0DnoVjrDPJt7ruigtC6fTUZSB+O7BKfkBt/nQ5
	O/xKlH3OGTK3JxKEb3tDn5xKjRI9RYd9dagjZzbicKoHKMWr1Wzm72ITNGboCUrpD2+lqeFY8T5
	Sz+UkWlkdPP8OMW1GLkCw7CyA1yGV9krZCv5C4yvnd6mmGc/CH/UMYUUVE6Ige4Or6x491/CfV2
	QFrqRhxE5pUil4m1li4cwQWrZgQ2eKq6EBjHh9+AIsb/3w41GMNyu8rTlVaGHGiL2H3NATBYUFy
	YU+wCnm/JK/f3bo5BeRgbDqIED++vDT6iMl5wOyVyLE=
X-Received: by 2002:a17:906:7315:b0:c55:4376:f908 with SMTP id a640c23a62f3a-c55eddb612amr113166466b.27.1797089046553;
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09931a6sm203716666b.39.2026.12.12.07.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	qingfang.deng@linux.dev,
	gnault@redhat.com,
	bigeasy@linutronix.de,
	26031212468@stu.xidian.edu.cn,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sat, 12 Dec 2026 16:24:05 +0100
Message-ID: <20261212152405.1188163-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359860.3146.12572744025587000630@kernel.org>
References: <20261129144319.1489366-3-julius@bairaktaris.de> <179605359860.3146.12572744025587000630@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 15:46:38 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should the second ppp_disconnect_channel() caller wait for the first one
> to finish the list removal and the grace period?

Yes, and "ppp: serialize channel operations with unregister" does that:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

PPPIOCDISCONN runs under chan_sem there, and ppp_unregister_channel()
takes chan_sem before its own ppp_disconnect_channel(), so pppoe_release(),
pppoe_unbind_sock_work() and pppoe_flush_dev() return from
pppox_unbind_sock() only after the channel is off ppp->channels and the
grace period has passed. This series depends on that patch, as its cover
letter says.

Julius
