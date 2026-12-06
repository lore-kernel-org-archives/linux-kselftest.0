Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552718;
	b=yVMXiAVpI30yGYlBZ86urlq/m0KIoq7Sla3jGeaXwcRD9DfhhPP9SjcvM8NZNJ/wuDj5
	 wgx4N4Q7npSX4v3rIXodIuuKnEMhkmyVkZcOgWPmOyU7G5qvoaWI9SGmqcj9Jz2jHOeoq
	 oA/su91amYgehmZJPbvWfLVloU7RIOrsj4hYw+ACd/1QaEdB7GEHszDkKxlb7EDATowfl
	 OoNzhxS+xhx4MjcKUUkvi1jmnoGMJ8xBB3nBW4wkSxKXemrDiNkDms8srgHei9IW4Rtzl
	 IxHwQE4obKpEP5cQ10Z6sjRLk66Pre1X/b02WCs3RAJpA9bG9vh69leUaP+xbojOIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552718;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=AS9ViaWfIWj7Ni3Hwqt6Kfl1RkxkeyyU8aZcxdp+kyI=;
	b=zSjJjedqN5EMe5rw6HPbJ6S26VAnYkkmm+A9P2wQTYqVbZh7ZRLTLN74sFyQsGpI1Pkz
	 G7khcZ5FjFJYYoLhZi3jCTJcHojrcs0CxIXKSCiC96czxp9o4XkTj6DKv1M7u/rr5arKe
	 M6G7J/3WR6744KwBBHbFolmRhWno1zMRBliNn3uDyVVYTTpCiwE63DCnWcPKFOLhi80F0
	 BNdxFJD/uiV8cMyc/kc5ykILwW2oCLlDHKd9BpcnSg/403AwctuQuYtsVZbWAJC51Zc5+
	 QWmLlRklPwTsFVr7vf1Pp1WnsHKtbOn9zzq8wXBArSZrYaqd5kCd+p/AxRW3bdcJznw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=well-founded.dev;
	spf=pass smtp.mailfrom=well-founded.dev;
	dkim=pass header.d=well-founded.dev header.i=@well-founded.dev header.a=rsa-sha256 header.s=s1 header.b=DUtHvAhv;
	arc=none smtp.remote-ip=185.205.69.214
Received: from mail.w14.tutanota.de (mail.w14.tutanota.de [185.205.69.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5B5606A324
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5B5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=well-founded.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=well-founded.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=well-founded.dev header.i=@well-founded.dev header.a=rsa-sha256 header.s=s1 header.b=DUtHvAhv
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w14.tutanota.de (Postfix) with ESMTP id DF1D31B843B80
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 11:25:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796552715;
	s=s1; d=well-founded.dev;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=AS9ViaWfIWj7Ni3Hwqt6Kfl1RkxkeyyU8aZcxdp+kyI=;
	b=DUtHvAhvd/oErnpLX77jOeK8ylSu0vDCzxwfTUFmgzTe22dfWvkDZ0kWpSf6VcUt
	ct1dVe/u9DvAUEkcn8NTRpA5BftHotuqLP+IWq4LPSz+I3UhjjuvoMjq5BkBEotgTcs
	m4c7d+D6hJnvNSQiIMZN1e2IO7NIphtPKKLCU62BVkhyb2gh8+GaTQ21Sk9EJ3qVWCe
	KyTWWl7LLwrN/+0PTzlGNp4OgICAYzUDUkIwP3DrZACrWbbz4f+I9juTtqKePQ9xJDu
	lVGRBsRjW59PH4cE1ikLCdGQatnc3z5yyIBbv7Rq3tfEanio0iw0rQ2D0+hqh5ZTvYt
	1hTjx2qM/Q==
Date: Sun, 6 Dec 2026 11:25:15 +0100 (CET)
From: Ramses <ramses@well-founded.dev>
To: Netdev Bot+sashiko <netdev-bot+sashiko@kernel.org>
Cc: Jv <jv@jvosburgh.net>, Andrew+netdev <andrew+netdev@lunn.ch>,
	Davem <davem@davemloft.net>, Kuba <kuba@kernel.org>,
	Pabeni <pabeni@redhat.com>, Jbohac <jbohac@suse.cz>,
	Edumazet <edumazet@kernel.org>, Willemb <willemb@google.com>,
	Horms <horms@kernel.org>, Netdev <netdev@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Kselftest <linux-kselftest@vger.kernel.org>,
	Razor <razor@blackwall.org>, Hangbin Liu <hangbin.liu@linux.dev>,
	Shuah <shuah@kernel.org>
Message-ID: <P89qkTt--F-9@well-founded.dev>
In-Reply-To: <179640115000.3146.17224906099933916576@kernel.org>
References: <20261203-bonding-arp-reseed-v2-0-de49c2a3bb1e@well-founded.dev> <20261203-bonding-arp-reseed-v2-1-de49c2a3bb1e@well-founded.dev> <179640115000.3146.17224906099933916576@kernel.org>
Subject: Re: [PATCH net-next v2 1/2] bonding: reseed the ARP monitor when it
 starts
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: 0163e381fa67fa966160938ffa017803050e57578bb1735d37cd25d20463a96a9bb3a550250bbc5eaa94bfdfd8cf3defcf1aa43859ae980630826bb8230f264e7f:015d0a5cb0e8a5f43808ced771848fee1ff9468754da0ce49deb9d950ebf71ac5c39d599abc252e5d539386e4b7fbcbac6:tutamail

> - [Medium] bonding: bond_arp_reseed_slaves() reseeds administratively
> down slaves

Right, v3 uses bond_slave_is_up(), so a stopped slave no longer gets a
fresh seed.

> - [Low] Two places describe the aged seed jiffies - (2*delta + 1) as
> being outside "the up window"

Fixed the wording in v3. The seed is only too old for the up test.

> - [Low] In its UP branch, bond_arp_seed_slave() does a plain store
> `slave->last_link_up = jiffies`

All other writers and readers of last_link_up use plain accesses too.
Annotating it is a driver-wide cleanup, out of scope here.

> - [Low] The commit fixes a user-visible failover bug but has no Fixes:
> tag

It builds on the last_rx series, which is only in net-next. v3 says so
in the cover letter.

pw-bot: cr

