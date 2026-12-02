Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230347;
	b=pUfpg+a3cESoeTGrtujgCwGNVkPU5QuMAPotvZX6oLjq7/z8LBaxS9xH3/TmZPQLQXee
	 3hSSnL90f+a//DGXSEl50Ozo6xgtfVn9b+pULiFaLZDcPEs/g+GtYYycvrqjZTepPP6hm
	 yz7Y/zkGNEQP5cxcLOkpQeIh7CbeURL2Q5qx3d6iLV/9nqNjBUBtUJHEGTDhlTrUGuOHP
	 UzfntdrGp+XJuw6gMdkDe+PK5wlnfzosGtfQHhAdzIDHRYNfEfsvS0pnhK8s1b7Gg1RmD
	 Z3yR0hPGj1Fye0G47tq6zB8EmfNorRMa7sYlFwvX3GYpvdUzvji5gz9WJxXE89iVnsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230347;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=n4p4c/Nl+SjIsrDbGSl4Ba5ZX2GhM9FnIHmqw+tg3yw=;
	b=4wQ0aXkiZ0DH65nopHXnVeiA707ND+4hfpaV6+qLroR3c6gkDDIfgGBJlImk3jRZ7H2m
	 Vi20VSM+ZpFVcO83tETZdBZTNnIKEXOmccn/VbpRR3/+Cc4PxJPtvI1NTZllDSZc/nqEa
	 HEj01Yg/vmX64TS2qcbpqd/YOjgb3c8DnXYiOz29FSD6Ah66tkSb1X3R97v7CyiyWwBI1
	 LcnOzJhOFo7AAwx2Qq4WUZQ1KOsbPxd5VOLMYWpaf3S0tUrnzV8VYkgAYlAD+DnJHs0Na
	 qf2V06io4EEaaGq4Q3DWU4zus/Q+puQKWmW/9R871XG5BMAMRPQ0UuRjAUdT2RyC/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dGyW1WOH;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E95A606A323;
	Wed,  2 Dec 2026 16:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E95A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dGyW1WOH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 865934E41849;
	Wed,  2 Dec 2026 16:52:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5968F6075F;
	Wed,  2 Dec 2026 16:52:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5150211EA1C8F;
	Wed, 02 Dec 2026 17:52:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796230339; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=n4p4c/Nl+SjIsrDbGSl4Ba5ZX2GhM9FnIHmqw+tg3yw=;
	b=dGyW1WOHQgbyu/MkxT26aWivz50H7jLgR/XdtoMiGqkSGLe1kzYIQaVV/lB10UbVKLD1cj
	/8OdmNbrdSQ3smI+cjz3TyUyUf8u4mdwo7PPYSRt/sPY24cpEY1suyXjxSEf/YJw/So5FC
	yAtHcMxagkRgLbLbUcnGF3+2ADJpdHHAgQzufPTOzyBelTt0k0oJuIdg31V+xJlqtzhkG4
	nc0uDkVC/ZNKsCvLBsql9tnONdG7TYkPWwyQ1wyFtRnh63xlCxLAfUhthwze9pE05kqQV0
	QZUCtRwRm/z5QienSYnLyLyLzcUcv+EcUztnvleZt1ztgIpit0zgZrZsJvWrfw==
Message-ID: <917cbde0-8fa9-41ac-9991-61e3d82eb2da@bootlin.com>
Date: Wed, 2 Dec 2026 17:52:10 +0100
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
 <10030baf-4e67-43df-b7bf-f3471c5c96a8@bootlin.com>
 <de504369-b7b4-4713-b553-7d4c5eec0809@lunn.ch>
 <c0004932-913b-4f6a-8de2-17661ca03f3e@bootlin.com>
 <c432fb2c-e551-4a31-bd73-ae59410d9ed8@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <c432fb2c-e551-4a31-bd73-ae59410d9ed8@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 11/29/26 22:16, Andrew Lunn wrote:
>> True that's a good idea, I could actually wire that up for the CI,
>> I have one such setup I can use with dwmac-socfpga + PCS lynx,
>> and I have some PCIe SFP cards that should support 1000BaseX, I'd
>> say this is a valuable test case to add.
> 
> Cool. That would be great.
> 
> There are also some PCS refactoring patches flying around it would be
> good to have some basic regression testing on. As Russell always
> complained, stmmac has an odd integration of PCS, so if anything is
> going to break it is likely to be stmmac.

It's been running this for a few days, already some interesting findings...

As you guessed, the autoneg is very fast in the fiber case, a few
milliseconds and it seems the Lynx PCS version we have on Socfpga
doesn't latch the link-down as it's supposed to, so we miss the
link flap in the selftest. I need to dig deeper into that.

And also, the peer is an intel card using ixgbe, and the drivers suffers
from the same flow-control oddities as IGB (bad advertising, support and
autoneg handling)...

I'll send all these fixes, then let the runner be part of the CI :)

Maxime
