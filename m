Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382072;
	b=OQtT52Bru+zHx9hrb342iDEQOHwl4XYRDSY9l3iC/4tyaUFloAi4VoAlpsb4u+NuE5AZ
	 nj7p6pJ1i+8Fw9Tizru+9l7Fg1eycawRySEzxuPxNwQpj7Nsj2vDTeDUrpARbwAd20d9l
	 /KJzPAkcQMCk2jKT8WD9mYUkSTilkot4bwQlLz4PxE6irf3UwXnTkz1rNAcX2DgAXE3BV
	 2292FkS2XZIQcehcqmV/tUCNRw0rm440UO6m/1Lo6JCflkZn9uUXx8ogFUCMWEl1hXavP
	 iy0+rKJIq6jDlK7H3vAwlvaYQ5LbLmHLop09vrkxE+BILniE8C4ugnKzUSf5cJXmCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382072;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9O7CuBTNy2WibRNvwJhZiTd+LJ6yhkALcoAoHTpm/I4=;
	b=4JQkPZk9o1/dVqND6diNKBzJ3iEC8ohvG6VzwBCQhdJ9OXFJl8oqz/cNyHrsEox5ipwM
	 psK8fS4Is6XDn0FcdwXC00G+weWoG0vEmZrRW5t940aS/I//7o26L5SsmwwVvGoZJXvyA
	 4I68x5ne3UMNiZbxo8D9ThmQz7Znsr4ZMvQGwJpwz8+BLjiOTFgUjEvLc5ooz5mwiqppz
	 +nIXTM19mpV1Xo8QRDqPbglM3sclDQWndSYsGquLa/hdmmIUy4dd0lm+Ge+1QNhQYIbjp
	 XWuzqLICW8DfpCgrvmmhB0VakwKHvJ++SyGUc3h/RsFiymSn9nRd1N02ea8rf2NQrhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2t+baUd;
	arc=none smtp.remote-ip=95.215.58.224
Received: from mta1.migadu.com (out-224.mta1.migadu.com [95.215.58.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB486606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB486606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2t+baUd
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/XjsmZhVQF8kbMJl/N2MN33g59Ny7VWd2poiPbUatyM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797382070; v=1; x=1797986870;
 b=u2t+baUduUcu+qNGjoYTyV0lb1MT8BkcZfiAaMG2sx8Inp590OWbVb519XCD+cGGvNok7X3p
 XjILYOkAQqMn5tSelht2RvjSoQuIRqaOHJ5xwWnW+8valEeBij3lqPZpVJXISCbIbYYd54Box3U
 01/uwn5B5KQEYnSy+hE/DryU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 0e5c259e28c722f8;
	Wed, 16 Dec 2026 00:47:49 +0000
X-Mizu-Trace-ID: 0e5c259e28c722f8
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 08:47:42 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Jay Vosburgh <jv@jvosburgh.net>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Jonathan Toppins <jon.toppins+linux@gmail.com>,
	Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/3] bonding: use curr_active_slave for ignore
 updelay if available
Message-ID: <ayHfrq0FO-g-OkJX@fedora>
References: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
 <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
 <1572183.1797353380@famine>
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
In-Reply-To: <1572183.1797353380@famine>

Hi Jay,
On Tue, Dec 15, 2026 at 08:49:40AM -0800, Jay Vosburgh wrote:
> Hangbin Liu <hangbin.liu@linux.dev> wrote:
> 
> >From: Hangbin Liu <liuhangbin@kylinos.cn>
> >
> >Based on bonding.rst, 13.1, when a bonding interface has no active links,
> >the driver will immediately reuse the first link that goes up, even if the
> >updelay parameter has been specified (the updelay is ignored in this case).
> >
> >For modes like balance-rr, broadcast that doesn't build or relay on
> >usable_slaves, the checking in bond_miimon_inspect will be ignored and
> >ignore_updelay will always be false.
> >
> >Fix this by using curr_active_slave for balance-rr and broadcast. The
> >modes that relay on usable_slaves keep the same.
> 
> 	I think it's worth calling out here, and/or as a comment in the
> code somewhere, that this is implicitly relying on the fact that
> curr_active_slave is maintained for all modes by bond_enslave /
> __bond_release_one, even those modes that do not explicitly use it in
> their TX logic.
> 
> 	The broadcast mode itself does not use curr_active_slave, and
> balance-rr only uses it for an IGMP special case, so I think that
> clearly noting this dependency is valuable as a warning to potential
> future optimization that might break this.
> 
> 	Functionally, I think the patch looks fine.

How about update the comment in bond_enslave, like

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548f..e32fcd897974 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2210,9 +2210,13 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 		/* always active in trunk mode */
 		bond_set_active_slave(new_slave);
 
-		/* In trunking mode there is little meaning to curr_active_slave
-		 * anyway (it holds no special properties of the bond device),
-		 * so we can change it without calling change_active_interface()
+		/* In trunking mode, curr_active_slave is not explicitly used
+		 * in the TX path, so we can change it without invoking
+		 * change_active_interface().
+		 *
+		 * Note, however, that balance-rr and broadcast modes rely on
+		 * it to check whether an active slave still exists in
+		 * bond_miimon_inspect().
 		 */
 		if (!rcu_access_pointer(bond->curr_active_slave) &&
 		    new_slave->link == BOND_LINK_UP)

Thanks
Hangbin
