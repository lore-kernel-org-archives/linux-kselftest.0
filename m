Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453600;
	b=QlVuckGNYQZN+PnPOq02p0l5LH263a4UGhX2VOuIZcECEvD3rBDXNYVCx1B2uErjAxPd
	 P4fsLctNYNFxPIk/nc1GgKofhqMb9RJFPLWyOouUIvrxuXEuHQbAbYvqfDzKWgLD4TgpV
	 uChXCONmawrHZYrDkLar/Xs7QbCSLcSD9hJhbHDMImctEoMI4Nm7wrP01UgdDo+71DzFG
	 u2Q3OCyn7aeZdRrQhC6DHJELAQiE8SujhUrdV6LR/s8d89r9j5cZkgjBfySSHRStp6vBR
	 CEYayciz4p+Dh+Wx4abC6gAenGYyU8Gk1tc6VRbCQQsTaoMqsDXy1Yiy3MsDRXZoe3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453600;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YCQHcjV0XQ8DvED/INr6vPe7aN7BPGaRVbLOw1kpkMc=;
	b=cMKoRaLpeubz7lyx1NdUsCmqEIdfZTbcWmTzDACZUvgz6IVs/weCvrqN/FaDhVsSt63S
	 YgAuRXjEC15OeXdBJ6koyhpFPKl6cDoAh1Q5pCcT1wvG/357pfKXwXBYuKq7OklUNuS3m
	 8FXsQiojfYjL3SlDNJcwuCrtvhsz1PLTXVeOfw6G+IGdMZN7iV1MZHh8xk/cwpcxTM1SZ
	 fJkaO43yBgqRVFLDcoU7EIdH82zgv6AaDzjqR+/X4Dq9JJznyHHFwJwk7b3nVR1CZPAuA
	 QgqdjJp8jMwpmaRmoK1Iv2mwHUtiW7pEzCsUQHZ/cIXDXZ65qXVylkJ49ZFT4lNxo5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQIJunRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AEF606A69C;
	Wed, 16 Dec 2026 20:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQIJunRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D76B1F00936;
	Wed, 16 Dec 2026 20:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453599;
	bh=YCQHcjV0XQ8DvED/INr6vPe7aN7BPGaRVbLOw1kpkMc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DQIJunRqxVSEbfRoL2WxRquhWUQXm+avcmk7Qkt27vtQrYZWh48RvyD18GaVBF66e
	 7Etziyf6LTDbJmsyUzg4RwSPvucyGH+VRhIEswx7L5xpUVgF6OCcdDpqMvXb1xSl9I
	 wTPaSphIG1JaUqVbH2RP+M3KMzXbNuFk0Q0EsXHaJxt6DnsgXu+U9jxsxnEg0yQ8hT
	 aKM8VkE1qhV/S+TuGL2XUJtActmwfK3vlIJvGgpO1XGvbSHW8Eu+/L+u+Zo4hPa1ud
	 4ljvrqOx/9ax627cdtxM+MI56z+5YK8Xnoy5KoUP6umaHgRUeXsW1QKsWnafbU5RC7
	 +x4O6pLgSkYkg==
Subject: Re: [PATCH net-next v3 2/4] netconsole: show the console of a target
 in configfs
From: netdev-bot+sashiko@kernel.org
To: chris@chrisdown.name
Cc: leitao@debian.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 corbet@lwn.net, shuah@kernel.org, skhan@linuxfoundation.org,
 gustavold@gmail.com, horms@kernel.org, rdunlap@infradead.org,
 linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
 john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com,
 andriy.shevchenko@intel.com, sashiko-bot@kernel.org
Date: Wed, 16 Dec 2026 20:39:57 +0000
Message-ID: <179745359769.3136.2526076905781628470@kernel.org>
In-Reply-To: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
References: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] One sentence in the commit message for "netconsole: show the
  console of a target in configfs" has no verb: "Let's a read-only…

--

netconsole: show the console of a target in configfs

This commit adds a read-only console_name attribute to each netconsole
target in configfs. The attribute shows the console name (for example
netcons_1) the same way /proc/consoles does. The name is set when the
target is created, so it can be read before the target is enabled.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name

> Let's a read-only console_name attribute to each target, which shows the
> name as /proc/consoles does:

[Severity: Low]
This isn't a bug, but this sentence is missing a verb. Should it read
"Let's add a read-only console_name attribute ..." or "Add a read-only
console_name attribute ..."?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797363782.git.chris%40chrisdown.name
