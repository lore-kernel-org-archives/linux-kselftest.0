Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986997;
	b=y67zErnA3JUzUx9Lq8leBuYhCKTZFOB/hvdiEia542G/tvNoUkiSCoh1ttzs+GZWw8Pz
	 Gr1g/p0NCIHjgSjqrsME5oeYwkpjL3DLZKPe0HoK8O8mOmy0BhYyu7pvSRp8waq9ZmiFs
	 Pe5WyTbXwzhnFTRKr69rPwSk7McBhT836AownvyZSEqHFuF0F6uubM4wWCN5Gy4Miu5iS
	 mjqYXhP6UgZexCRLdlv49N9x0/B0gnkSPvMxovLXuw1w0sNSRrN6Jg1ca5s3owHdPCD6Z
	 PeSm1x80V32wjJ/QNT+SpXbAtZkv+39mTcvUSxvzMig/xZIRQgeBrLx0igMDduoIRjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986997;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=oP9Amy7jIwZBGWTCFgBgNjz2oxR54VoBvtMQkGuJGcw=;
	b=qYmL/mb7FYfDQUbEFdANVpAKnfOUCCONin9U8raWmqcUaJ91C2wi79AXXWgTHj1kMHer
	 KdpfXQ9PRWZfj2dpO8nnl7Gsau9+TXzcHvlrCUNMQZbKL7l/QMkfx/kTYRN7fw77vvPZE
	 ywrsu64JfK7QQjlXhzGYPdPhKl2BuLCW/VxJxd1355YBqiziIfLSn1gW33C44GM79j8tl
	 sxBLp49DC56LMxLVC9BhCQvedlIu/MhfFTH/fiHHxXZ6GxOWv3cUUzcPKd43bOIyixNsv
	 gLlLUiS3UNfUcblZCW9DM6REbI5GPQLSHKymnWZHKYZeX7W835lD1wgDJ141X6g77Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=PkwDDuyE;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14388606A31C;
	Sun, 29 Nov 2026 21:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14388606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=PkwDDuyE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=oP9Amy7jIwZBGWTCFgBgNjz2oxR54VoBvtMQkGuJGcw=; b=PkwDDuyEsdkDUibr5Fepy5ZwLw
	zjoc98yRkhRauvNkOpX7b+c7jz39xO6htql8za/f5LW9EFFrgWg0Y+RltnDnk8y3ovapnCZ8e8ZuZ
	UlzdqrDzelUUaaQDvU+0jb262ESXiWHsLGV4gL76r/T9FtcyolHl1Yp7XzXC17G2Nl1U=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXmFv-002Coc-8D; Sun, 29 Nov 2026 22:16:19 +0100
Date: Sun, 29 Nov 2026 22:16:19 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Breno Leitao <leitao@debian.org>, matttbe@kernel.org,
	thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2] selftests: drv-net: pause: ensure the link
 partner sees the link when probed
Message-ID: <c432fb2c-e551-4a31-bd73-ae59410d9ed8@lunn.ch>
References: <20261128101725.17398-1-maxime.chevallier@bootlin.com>
 <8c278a5e-588f-4b8e-a89b-2dfcafef2e64@lunn.ch>
 <10030baf-4e67-43df-b7bf-f3471c5c96a8@bootlin.com>
 <de504369-b7b4-4713-b553-7d4c5eec0809@lunn.ch>
 <c0004932-913b-4f6a-8de2-17661ca03f3e@bootlin.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c0004932-913b-4f6a-8de2-17661ca03f3e@bootlin.com>

> True that's a good idea, I could actually wire that up for the CI,
> I have one such setup I can use with dwmac-socfpga + PCS lynx,
> and I have some PCIe SFP cards that should support 1000BaseX, I'd
> say this is a valuable test case to add.

Cool. That would be great.

There are also some PCS refactoring patches flying around it would be
good to have some basic regression testing on. As Russell always
complained, stmmac has an odd integration of PCS, so if anything is
going to break it is likely to be stmmac.

     Andrew
