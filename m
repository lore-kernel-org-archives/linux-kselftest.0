Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685343;
	b=NT8gPV3uNx+uRCNmDzjKzCENcvMBQloNkXQLRXKee6+B0/7Akqwrvi7OtNGmILE2PEQd
	 nlaZhdsWOe+KYRH4DDabAodozUhXDAGXSZyY9cOFkyaTPkfwhBgWOg/p+EETyD1/dgVfx
	 lnRAyXGxRM8nXT5/gFB4jCFFruUb3dAuK+YTsBT6mcvnxTHAHUlae8j2l9vfZDRV+RfXN
	 JI2UiHeWXOWNCJdxGteNtKAd5OiSZBmzkjgrsmbDgVDPGN+YmdtEUwSSjtx81kpA61/Bb
	 jOYT/uIhwhY3B+P0Xuo64W6yyR0558qYWmcMlL3/GJLfxN1LDL0C7KWt+oYCVgPwSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685343;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NoeeyWYZ2O3bl9N5QMuv3aSyr/W7xZ/BAFLB2QcyWi8=;
	b=Ol28PtPHt/PwnNfsyTll1Jc/LgHd6EYqwe1Rxn3NG2ErQxx+qiEQWntcglvmJOq///5L
	 7oXvXI9butoNibmA0lhuIxKmqtl4pEfVptad1wuuB4ybXmYnOLauYl44CnW80jMz2jw/5
	 +o2E/ANR8DwsJxyQXni+zO0HOnVWjTwEv2m5OmywLnl3n8ngrHYeOPamzK8lj2vrfaBBy
	 LIYXyaLouZEgKncNULJHfhOrjYz7OnGpfjQOXpekmdzJ9xro2/HhtfY4gMM54tiBpWJUo
	 hWrgCrVJF/l76ftInyXOzw8hBHq1aUDzylgkDB7dyFnNmuQBHKACA2vW4b/AhuZW8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0OkK3Ys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33578606A31D;
	Mon,  7 Dec 2026 23:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0OkK3Ys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59211F00936;
	Mon,  7 Dec 2026 23:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685342;
	bh=NoeeyWYZ2O3bl9N5QMuv3aSyr/W7xZ/BAFLB2QcyWi8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=m0OkK3YsLe8To0m9902MBA5e9Q64gms0UIZMOisIT/Hmx49AKMJRD38gJoYojOLKD
	 D+/7lgjbNFZG32aDfXWj5tToxRhnRNixQs0ZJlJ+IOkMOUM0ADbpsUpGx0tUjS8twI
	 uTU6v+8KKPAwMLWxg6HCF1My/IvTn33sks4zb9u+bNN+L1zAhz7q6Hgz4D6+/rAfZS
	 ZBICwVdkkXJAYpqUE9VnWJJA8EaqdZEdZdoUye6w3xW8Qw3dp/6Z7PjO8sJUUhOprD
	 aw2FALQhsoabjIsWnlYjhcqUkF/dBKxVgpTqjM8REZ37QnC4XytcMdcgmkgr/IqOW2
	 VjhG0MZEbO6HA==
Subject:
 Re: [PATCH v2 1/2] netconsole: give the console of each target a unique name
From: netdev-bot+sashiko@kernel.org
To: chris@chrisdown.name
Cc: leitao@debian.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 skhan@linuxfoundation.org, gustavold@gmail.com,
 linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, andriy.shevchenko@intel.com,
 sashiko-bot@kernel.org
Date: Mon, 07 Dec 2026 23:15:41 +0000
Message-ID: <179668534141.3148.14317893941174293446@kernel.org>
In-Reply-To: <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
References: <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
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

- [Medium] netconsole: target_list_lock held across O(N) scan in
  make_netconsole_target()

--

> diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
> --- a/drivers/net/netconsole.c
> +++ b/drivers/net/netconsole.c
> @@ -1877,16 +1919,35 @@ static struct config_group *make_netconsole_target(struct config_group *group,
>  	if (!nt)
>  		return ERR_PTR(-ENOMEM);
>  
> +	in_use = bitmap_zalloc(MAX_CONSOLE_INDEXES, GFP_KERNEL);
> +	if (!in_use) {
> +		kfree(nt);
> +		return ERR_PTR(-ENOMEM);
> +	}
> +
>  	/* Initialize the config_group member */
>  	init_target_config_group(nt, name);
> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
>  	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
>  		 name);
>  
>  	/* Adding, but it is disabled */
> +	dynamic_netconsole_mutex_lock();
> +	mutex_lock(&target_cleanup_list_lock);
>  	spin_lock_irqsave(&target_list_lock, flags);
> -	list_add(&nt->list, &target_list);
> +	index = netconsole_free_console_index(nt->console.name, in_use);
> +	if (index >= 0) {
> +		nt->console.index = index;
> +		list_add(&nt->list, &target_list);
> +	}
>  	spin_unlock_irqrestore(&target_list_lock, flags);
> +	mutex_unlock(&target_cleanup_list_lock);
> +	dynamic_netconsole_mutex_unlock();
> +	bitmap_free(in_use);
> +
> +	if (index < 0) {
> +		config_group_put(&nt->group);
> +		return ERR_PTR(index);
> +	}
>  
>  	return &nt->group;
>  }

[Severity: Medium]
This keeps target_list_lock held, with interrupts off, for the whole
walk of target_list and target_cleanup_list in
console_indexes_in_use(). It also covers the find_first_zero_bit()
over the 4 KB in_use bitmap. Before this patch the lock only covered
the list_add().

target_list_lock is also what netconsole_device_lock() takes, so it is
the nbcon device_lock that nbcon_emit_one() grabs for every threaded
write. With many targets, every mkdir in configfs now does two things:

 - It keeps IRQs off for an O(N) strcmp() walk over large
   netconsole_target structs.
 - It stalls every netconsole printer thread for that long.

Creating N targets also becomes O(N^2). The commit message tests up to
32768 targets sharing a name, so this is not only theoretical.

As far as I can tell, every place that adds to or removes from either
list also holds dynamic_netconsole_mutex or target_cleanup_list_lock.
console.name and console.index don't change once a target is on a
list. If that is right, could netconsole_free_console_index() run
under just the two mutexes, with target_list_lock taken only around
the list_add()? The lockdep_assert_held(&target_list_lock) and the
comment above the function would need to change to match. Or is there
a writer I'm missing that only holds target_list_lock?

Separately, a name shorter than seven characters gives an untruncated
console name that no other target can share, so the index is always 0.
Is it worth skipping the bitmap_zalloc(), the two mutexes and the scan
in that case?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796594604.git.chris%40chrisdown.name
