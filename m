Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955220;
	b=RZgZ6vvAws5oYgr9+4bW9hCSLIX/ki3YOuERlSRctrEaUj+7vu/Os4TuO3xOKNbexBUt
	 O5IS+FZ5W/BGjYvZLqGmOfar2oyOnz+PSJcYcTtPnsy6o1e8mlvulgcQbfli4omghjFV4
	 dSMUw6xlgdi59DbcVkmBBfjbP0NwpMd6gu6KQTaLhBoF3YuHWIivnzzHchfDkT593jjAS
	 IqWw42wv7lvUnpc9FFlnoElBNES9CL+WRToCs0xwhJruXw0Io4TLZ51Xrrw941Q/sk/bT
	 zdNgX7JMjLrhN2nS1itMxZ3s+0rXMBQzoXes3BBuv7LqaEbvW1PExEyAKp01eYx+0sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955220;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=0e5pVdaxjEHhkBKJrdqkyF+H4NJQZyZk8mivrI9/4Zc=;
	b=jkOPctGd2C+8aWgkngrGJh5qfqNtxf2VOBRZrOJGH2rJVNVd8oKjjr2p/B/rEBuNSkbq
	 l61I6h4rEQWGusLJ0QkPjB7hJLbgDqhq7FShOtxGjGwlkHWXQuU/3k5p0KdrPoFxS7lB3
	 MoI6F3KIWIhi6GxL0XhFJv8It/wibTfDSylSss+XTwzNS39qQ9frIFoDfdlY3A5P6TAYY
	 kzfFaBI7aYuw8YksoQV6W4zPDSAtePXDl7jf/ZTkQHgK96ibJm4fIeAX1zviMikZfVgSJ
	 4kcAa58wnH1zjvBU+na7ao3Jg6o4qyq6GsHLs9ojOidjtom85JmasmQ3wQ5qn381PuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lkBxGVFW;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1CB606A332
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 12:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1CB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lkBxGVFW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BE9704E417F4;
	Sun, 29 Nov 2026 12:26:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 750326075F;
	Sun, 29 Nov 2026 12:26:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8556311EA0453;
	Sun, 29 Nov 2026 13:26:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1795955209; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=0e5pVdaxjEHhkBKJrdqkyF+H4NJQZyZk8mivrI9/4Zc=;
	b=lkBxGVFWmWi2bZ/NCK57/dvHZXpWwNh2Atdy0+hAOysksVxqpxVcXJ7fVxinJlwKkOVt+M
	X4C+1gEES3g4+edpdIOKt21A3ATWntEF+oZwEt+hfd0ZJUC8N+oqoq1LYs/UXXV8WXaYkc
	dI7ZWvq5z4sq3ObzxibbO0gSV+WbXxGbPGBL9PtTIBUxnP77JxOKnfFaahMKrNtCbYGd+x
	n2xsn+sOWfrRV+1T06zu6b/8jn0bipdOdlIgyUARnxFizJiyzheEEYL4uJHpEEsX5jBreD
	iflrxONmqrDqcdWA7BTFI/xq1r9Ma490CNWp1FPNuMva8O5JchEXymcfkGnLqw==
Message-ID: <10030baf-4e67-43df-b7bf-f3471c5c96a8@bootlin.com>
Date: Sun, 29 Nov 2026 13:26:34 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] selftests: drv-net: pause: ensure the link partner
 sees the link when probed
To: Andrew Lunn <andrew@lunn.ch>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>, Shuah Khan
 <skhan@linuxfoundation.org>, Bobby Eshleman <bobbyeshleman@meta.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Breno Leitao <leitao@debian.org>,
 matttbe@kernel.org, thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261128101725.17398-1-maxime.chevallier@bootlin.com>
 <8c278a5e-588f-4b8e-a89b-2dfcafef2e64@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <8c278a5e-588f-4b8e-a89b-2dfcafef2e64@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Andrew,

On 11/28/26 18:07, Andrew Lunn wrote:
>> This has been found while running the stmmac kernel selftest suite
>> between an imx8mp + ksz9131 PHY and a Intel i350-T4 card, the
>> renegotiation happened too fast to reliably see it on the intel card
>> side.
> 
> The logic of the patch makes sense. So i've no problems with the patch
> itself.
> 
> I'm just curious about not being able to see it. Autoneg, at 1G, take
> a little over 1 second. So if you can poll at 0.5s intervals, you
> should see it. Is ssh to this machine really slow? Or is the Intel
> i350-T4 driver doing something odd? Slow at reporting the down? Fast a
> reporting the up?

The main issue is that we just didn't poll at all, so we sometimes read
the carrier change counter in the Intel card before the link had come back
up, and sometimes after.

Looking at the timings on both ends of the link I don't see any real
oddity, it takes around a second or two to renegotiate the link.

The main reason I missed this before is that most of these tests were
skipping on the stmmac CI farm due to me using cheap USB to Ethernet
adapters that didn't support Pause. Only one or two boards did the full
Pause test.

Now all 12 boards (well, 11 right now as the Motorcomm PCIe card is
apparently fried) are connected to these IGB peers that exercise the full
Pause tests. Maybe IGB gives the results a couple of hundreds of milliseconds
later than the previous peer I used for these tests, and that's enough
to put the test right in that racy window :(

Maxime
