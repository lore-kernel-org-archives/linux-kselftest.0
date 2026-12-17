Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498447;
	b=ecdgorsjMSjZhN+ORtTlw62Ujq5+GpOkyhrmCDBd2h0VKViWyhyMtDU6KqDEjOiVE3JK
	 VngR2mZwunEL/zhmxPcnjRRV2tDbXu9cgU0YUaA7CzfbEp3tPlVdPXfJTmiAwD2oIvar+
	 AHipdvXdJG0LYTn0zI70gP/IuFvoP1HgcbZCh6jzYXqgqwIUFYyw3FdWG1vcyDT5MPhVe
	 lNVswP1FPDHIt6igSc25cPPVRAQP2Nnf8Q7/V67JoRkt7O2w6SgaePyS0Ax/Lp/odQvC8
	 YrPltmQLprh8AjXU41LENp+becLisRlaf7hF+f2FZ/OADwVvYdfNXyVoGCKPgT98nPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498447;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LYWEEqtGm1LgDFvDMVTEwj/uEGvM4sGeBPIu3TNVuUY=;
	b=ZlBX9MHyOh4gYhAtrb+zvOLSqnY/iXA12O82h7giVxQ2aDpwac4tn1IS7T6sOmz1hr+v
	 JwbnQwpgNR14igDkcti+SvBe7etBlUZ7d69KiIdpPTTTN/fBxaJnIVvlAFxJdU6vzUouz
	 +We6rU5eI66GbLFi+/wyJCSWR+vMhDniE55hmTXNlwYe1bLW4TcQ8HVlzn+tL9rByk0Yn
	 FLH0HxEU7tXnRY/Fygtfeu+yMqaI1jgj9gym6e40HvM7aqmiHbHqgPHqNAOAG5DsKHQsd
	 xrGYDm091GA5fWA7i906agYYXdrq9DF8ECk2MfczhSe2wxTwD/wA6E5879+UKfCOKbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cf13xm1T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ABA606A31D;
	Thu, 17 Dec 2026 09:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cf13xm1T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718BB1F01566;
	Thu, 17 Dec 2026 09:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498447;
	bh=LYWEEqtGm1LgDFvDMVTEwj/uEGvM4sGeBPIu3TNVuUY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cf13xm1TRyb23D5uLxHSmCfIx35JjR8If0OCScN5dUxqloH5PNCWvkjUAe+LC6wSK
	 78veZzuAToR+0fcCGSG+HE67gjrSbQUSthqYk+W5JAg+W3dnoc7i2Y+sTgAs7xZB7m
	 +HHaGR31KtHviJZrzwEPYWm5DWI18obpgBFNnNDFc52W9uaMMkuZE/3uWVqcZWXf0Q
	 4sCuVZnqS/NBQJ+zOiMeWifOJsgQpMz515c/Dz0aWVeqo5mPOduc6i03oqEiwTvWJH
	 XIlH956WwUt7zXXg01sDLMWL4RhMI+HQQmSonEoxf+8ZKugnr4slpEnpGixe4VUM8m
	 r3mxArdg7bC9w==
Subject: Re: [PATCH net-next 1/3] bonding: use curr_active_slave for ignore
 updelay if available
From: netdev-bot+sashiko@kernel.org
To: hangbin.liu@linux.dev
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 jon.toppins+linux@gmail.com, shuah@kernel.org, jay.vosburgh@canonical.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 09:07:25 +0000
Message-ID: <179749844599.3147.1342882143312184521@kernel.org>
In-Reply-To: <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
References: <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix leaves balance-tlb (mode 5) and balance-alb (mode 6)
  with tlb_dynamic_lb=1 (the default) on the usable_slaves branch of…

--

bonding: use curr_active_slave for ignore updelay if available

This commit changes bond_miimon_inspect() so that balance-rr and broadcast
use curr_active_slave, as active-backup already does, to decide whether
updelay should be ignored. Previously those modes checked usable_slaves,
which they never build. All other modes keep using the usable_slaves
count.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index e6e7a58179d7e..d313126c96afb 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -2707,7 +2707,9 @@ static int bond_miimon_inspect(struct bonding *bond)
>  	struct list_head *iter;
>  	struct slave *slave;
>  
> -	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP) {
> +	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP ||
> +	    BOND_MODE(bond) == BOND_MODE_ROUNDROBIN ||
> +	    BOND_MODE(bond) == BOND_MODE_BROADCAST) {
>  		ignore_updelay = !rcu_dereference(bond->curr_active_slave);
>  	} else {
>  		struct bond_up_slave *usable_slaves;

[Severity: Medium]
Should balance-tlb and balance-alb with tlb_dynamic_lb=1 (the default)
also be in this list?

Commit f8a65ab2f3ff, which is in the Fixes tag, moved TLB and ALB off
curr_active_slave along with RR and broadcast. In dynamic TLB/ALB,
miimon does not seem to keep bond->usable_slaves up to date.

When bond_miimon_commit() promotes a slave to BOND_LINK_UP, the path is
bond_miimon_link_change()->bond_alb_handle_link_change(). That function
only rebuilds the array for nondyn TLB:

drivers/net/bonding/bond_alb.c:bond_alb_handle_link_change() {
    ...
	if (bond_is_nondyn_tlb(bond)) {
		if (bond_update_slave_arr(bond, NULL))
			pr_err("Failed to build slave-array for TLB mode.\n");
	}
}

bond_slave_netdev_event() does rebuild the array on NETDEV_CHANGE.
However, with updelay > 0 the slave is still BOND_LINK_DOWN or
BOND_LINK_BACK when carrier returns. bond_slave_can_tx() requires
BOND_LINK_UP, so the recovering slave is not added and the count can
stay at 0.

Here is an example. All ALB slaves are down, and slaves A and B get
carrier back within the updelay window:

  carrier events for A and B
    bond_update_slave_arr() -> usable_slaves->count == 0

  inspect pass 1
    ignore_updelay = true
    A -> BOND_LINK_UP, ignore_updelay = false
    B keeps its updelay

  commit
    A becomes UP and curr_active_slave is set
    usable_slaves is not rebuilt (dynamic ALB)

  inspect pass 2
    usable_slaves->count is still 0 -> ignore_updelay = true
    B's delay is forced to 0 and B goes UP at once

Can B skip updelay this way even though the bond already has an active
link? bonding.rst section 13.1 only allows this for the first link that
comes up when there are no active links.

The commit message says:

  The modes that relay on usable_slaves keep the same.

Dynamic TLB/ALB do not use usable_slaves to transmit, though.
bond_mode_uses_xmit_hash() excludes them, and the bond_update_slave_arr()
kernel-doc lists only the nondyn TLB/ALB case:

  * (c) (BOND_MODE_TLB || BOND_MODE_ALB) && tlb_dynamic_lb == 0

bond_change_active_slave()->bond_alb_handle_active_change() keeps their
curr_active_slave correct. Would a condition like
bond_uses_primary(bond) || ROUNDROBIN || BROADCAST cover these modes as
well?

The later selftests in the series do not seem to hit this case. In their
"honored updelay" cases, a later NETDEV_CHANGE always rebuilds the array
after the first slave is UP.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-bond_balance_rr-v1-0-9a19f8aedac3%40kylinos.cn
