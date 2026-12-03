Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337472;
	b=4cdcKXIY1O2jsRDkMn7nZ3g9lPRAC9XSvlHcpmbWwtMbZ8KqdmvqlFfnqnE738sCU7P5
	 MIm3j28O5ussPWaVoquIVTHp1jp6MQS9Bixo7Wx5zpFoxX5+bwAB5xV86+7fUYJe/+K2A
	 Xw5kReajvEhmsCzDg7HM5gqgl8fVNOkgYUeZDDrgy5qdiyAnIQPdozOS7Y85pFAegDkQl
	 3ZmwruhMEYNBWVQPpdPuhWlE7nulSej9zRkOkGChUmFkSLd3qnkqP/h6N10tIOA61+FIi
	 v/CCQNmj5Eat5LvAdKvTJS4LWIUbbp/a+3dULiOzdklI+7jm5eMYCGw4KOSV9x1sbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337472;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=wRwqo/3z1jkYyaMMP1WzbxX9O2lW7hPQxYvNoZThkPw=;
	b=lg7ulbUw8KmdEcOBCjS7k1BZ1fzrZ6gheTVBsDi5h2quK4snqsxkgZ8ZW/KoVKCekd3J
	 SWhg3hyZojleiUshIOTjjJzD5sRlZzEhJc0gj50ewVYBrWIGxU2mnY4MmjFJYaO9KqPa7
	 p2lo9olsaIuFVSFD3VzPvAsnV8fv0HxgI69pFuwMUjM9rgGCAMhyCg/L+z78S358RIk6J
	 qWSQ1iw8M65AgfpSLpksTwlKx7kWk9rGEK1KZcv08ZQQLeufXpCxAHYv7nm/HwVZsfVcr
	 hu/FMgw5E6yrXXU1nJ6S+wKRRdFz03/JVTTfyAeiw72zxuawNp/YYg/mZlistfNrZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=tMF0qXTG;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26C1606A322;
	Thu,  3 Dec 2026 22:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=tMF0qXTG
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 67789A08C5;
	Thu, 03 Dec 2026 23:37:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796337468; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wRwqo/3z1jkYyaMMP1WzbxX9O2lW7hPQxYvNoZThkPw=;
	b=tMF0qXTGp71EgbVJJ9ZKzCeFstk1RRcSnzsnjY5bvfUDWtxXR+D09wPTQsfdHUmNFKgXmj
	UrF0MtMYs9VEAkRZHuzFo3+9ISn89A1peJqBGnc04WKFqgutsYLJubCNX+scP/CQU0SUKp
	HF+QU+E5LEVyRThb0ChcMrsf60Q+gweKDaAC++vOCZiv6zA7N8UyZPbrddM/9AHRHj1eWe
	DxVb0fKI0nX5/wEnYnziHu503o9FHNLSCFe/GRl3GWwePKV4ZDWg+3zUsR6JXbFUkVi+Du
	99Wh8HootXjl3exbYMzWYlnO8vyLBLqHmmGt483wCXg7guOfJP75T1V3O5kQww==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 23:37:45 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Hideaki
 YOSHIFUJI <yoshfuji@linux-ipv6.org>, David Ahern <dsahern@kernel.org>, Shuah
 Khan <shuah@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, Jiayuan Chen
 <jiayuan.chen@linux.dev>, Angus Peng <angus.peng@broadcom.com>, Maoyi Xie
 <maoyi.xie@ntu.edu.sg>, open list <linux-kernel@vger.kernel.org>, "open
 list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>,
 bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH net-next 0/2] net: ipv6: add strict RFC 4861 6.3.6 default
 router selection
In-Reply-To: <2d5903ab-4468-4ef7-b1c3-bebc25361980@broadcom.com>
References: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
 <20261202082914.GA2477721@shredder>
 <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
 <20261203080808.GA2943151@shredder>
 <2d5903ab-4468-4ef7-b1c3-bebc25361980@broadcom.com>
Message-ID: <f8d44a981b3f334fe84563fd880bc043@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 3.12.2026 18:25, Florian Fainelli wrote:
> On 12/3/26 00:08, Ido Schimmel wrote:
>> On Wed, Dec 02, 2026 at 03:37:22PM -0800, Florian Fainelli wrote:
>>> Thank you Ido, is the AI review going to happen if it is not in the 
>>> review
>>> queue?
>> 
>> I see that it was already reviewed and currently embargoed:
>> 
>> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130222631.1786545-1-florian.fainelli%40broadcom.com
> 
> OK, what does that mean exactly? Is there an explanation of the 
> terminology and the different states available somewhere?

That's the normal behavior.

Each series is held under embargo for a while (usually 24h or netdev, 
longer over weekends to give maintainers time to breathe)
to prevent quick respins driven by the AI review [1], and to keep people 
from using (cl|s)ashiko as a personal LLM reviewer.

I don't know of a written explanation of the states, but Roman's talk at 
this year's LPC covers the whole flow. If I remember
correctly the embargo feature was developed esp. for netdev. Each 
subsystem does this differently

Once the embargo ends, the review is public at the link above.

[1] https://lists.openwall.net/netdev/2026/11/23/395

Regards
Nicolai
