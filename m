Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453601;
	b=hmGwQmjCTxMRi3njIIaIpmdFK5qa4vGjbGlbgsHm6yugto6tO+iCF0Ef7z9ig6D9hW45
	 MUCFApOZQ9uRt+IaLd5C+/4GQXxzzySDs0WJXQmb84DfmIBsp+cIe9mp4xNrCKGDxQKmS
	 2b0mkBwbTRYQmIyhnPvq9IBk5+xS8PyPzypCpX0GWyw7v72szWBrNEHHLAo4XRjN1zHCf
	 j2EQUk5gyStAhOBBKU1Ybm0oNORsfB0Yh+PvRL2QsDlIstlHdcM0/f9QOh+tpFqL+ONkK
	 ReosDwFnWcyzNgVOeEA1pljkXTuhU9ub5IQjIlNI2YFkP5febuI8gM/uJDnELtwgARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453601;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4tVOJLRLCU1RMfOHiEqz8f92328Wc2unMdxwTQQFdYU=;
	b=fpOX1DFm54E+ywEZ7cG7KCzGV9aQ01G234G/Cb70iOqk8Vz5AxuziC2kPSFJjAAf4E9I
	 0MqF4X+kwafRWfCSiXaiEDSw0hcn91+NJ8JVnGuEFht74JCZRTF3YobKiUzLEfUQ13Dqu
	 sKPPwmnJlRnLHVFfSuQGfFCi/300FvTWFm5Y05zUtoIITyWoHFr86NoXzu+Z6ZHlunKxL
	 kl3oaYT5elkPGj+na3lXRYAdHT1oDcCtNq8F3d78K9vO7JvxQ0zFljmwvy9XWipHKCKqi
	 Zr2OKxuaG3ZVyyvD7emaD523Iduq9deEDXwm32EX2ywyQVxfr4Om6qzVAUXsK1i2nSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxdLSh6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2C2606A6BB;
	Wed, 16 Dec 2026 20:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxdLSh6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B1B1F00936;
	Wed, 16 Dec 2026 20:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453601;
	bh=4tVOJLRLCU1RMfOHiEqz8f92328Wc2unMdxwTQQFdYU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dxdLSh6toLvsU0+6xkEM/dhnETqC2/yod7Ktyt9G+laCyJKLDRG4d3SipkTITvg/d
	 K319psvP0ssi9nJc5henSik3D87RJCxsy+P/OonsUCPb/PbzIwJdp9mPZYUz37mXeW
	 gewhgWoa/HsN/g5p0tXAQwr6eloR2vbKQv8OTqbYanPCKczVRWCTcd2xseWBRwT/a6
	 O0ZorGAmec4oRwC/i66XGUKjRcDnBDwCj1oXXvwgl9tMxllvyssZ73GS1JH9KCs0EA
	 +VvMRK6bT6yvHdzg7FRxEBL72Wa5IEY7vGxI9ZDIuftBD7LHnNq9Nrd/aJV5l3aKI6
	 CtvTxWdX68aRQ==
Subject: Re: [PATCH net-next v3 3/4] docs: netconsole: document console_name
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
Date: Wed, 16 Dec 2026 20:39:59 +0000
Message-ID: <179745359975.3136.9548544499472160023@kernel.org>
In-Reply-To: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
References: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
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

- [Low] In Documentation/networking/netconsole.rst (lines 152-154), the
  new paragraph says flatly: "The index has nothing to do with the name…
- [Low] The new doc text (Documentation/networking/netconsole.rst line
  152) says "Each enabled target registers a console of its own, which…

--

docs: netconsole: document console_name

This adds console_name to the table of netconsole target parameters. It
also adds a paragraph saying that each enabled target registers a console
called netcons_<index>, and that console_name is how to find which console
belongs to a target.

> diff --git a/Documentation/networking/netconsole.rst b/Documentation/networking/netconsole.rst
> index 82b5d169d200a..efb1ed6eff407 100644
> --- a/Documentation/networking/netconsole.rst
> +++ b/Documentation/networking/netconsole.rst

[ ... ]

> @@ -148,6 +149,13 @@ address from the egress interface when the target is enabled. Writing any
>  value to it, including 0.0.0.0, uses that value verbatim and disables the
>  automatic selection.
>
> +Each enabled target registers a console of its own, which /proc/consoles

[Severity: Low]
This sentence ties the console to the target being enabled. Is that the
whole story?

When an interface event stops a target, netconsole_netdev_event() changes
its state but does not unregister the console:

drivers/net/netconsole.c:netconsole_netdev_event() {
    ...
			case NETDEV_RELEASE:
			case NETDEV_JOIN:
				...
				nt->state = STATE_DISABLED;
				list_move(&nt->list, &target_cleanup_list);
				stopped = true;
				break;
			case NETDEV_UNREGISTER:
				nt->state = STATE_DEACTIVATED;
				list_move(&nt->list, &target_cleanup_list);
				stopped = true;
    ...
}

enabled_store() even has a comment saying the console is kept on purpose:

	/* Interface events stop a target but keep its console */
	if (!current_enabled)
		netconsole_unregister_console(nt);

enabled_show() returns state == STATE_ENABLED, so in this case the enabled
attribute reads 0. Meanwhile netcons_<index> stays in /proc/consoles until
the next write to enabled, a resume, or removal of the target.

Should the documentation mention that a target stopped by an interface
event can still have its console registered?

> +lists as `netcons_<index>`. The index has nothing to do with the name of the
> +target, so read console_name to find the console of a target::

[Severity: Low]
Is this accurate for targets created from the netconsole= boot parameter?

The earlier patch in this series that gives each target a unique console
name says:

  "The targets from netconsole= are created first, so cmdline<N> still
  has index N."

The code appears to guarantee this. alloc_and_init() takes the lowest free
ID:

	index = ida_alloc_max(&console_index_ida, SHRT_MAX, GFP_KERNEL);

When alloc_param_target() fails, its fail path gives that ID back:

fail:
	ida_free(&console_index_ida, nt->console.index);
	kfree(nt);

In init_netconsole(), count only goes up when a target succeeds:

			list_add(&nt->list, &target_list);
			spin_unlock_irqrestore(&target_list_lock, flags);
			count++;

This loop also runs before dynamic_netconsole_init() registers configfs.
That means cmdline0 gets netcons_0, cmdline1 gets netcons_1, and so on.

This mapping is also the only way to know the console name without
CONFIG_NETCONSOLE_DYNAMIC or a mounted configfs. For example, someone may
need to name the console on the kernel command line before userspace
starts.

Could the paragraph document the cmdline<N> to netcons_N mapping instead
of saying the index has nothing to do with the target name?

> +
> + cat console_name
> + netcons_1
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797363782.git.chris%40chrisdown.name
