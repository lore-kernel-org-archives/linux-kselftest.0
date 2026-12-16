Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382076;
	b=aYxnRq9D+B9gpdk6sr61RsEFblLptfYH8z4wUGT1HRPLo45w8chN44s+c5vkdVBxvZni
	 sKuGTd3EAOe14q3l8+a+leVi0anlHYVkOSukZIaEguCxUGPTF1DhSQ/O0/tQjvt9jn94q
	 KAKpVPKhomWedJtGd2sE0MghcVBTf/aspsyzaD6yxVSkahsJeGsxDQkQ9hOkxLgGtc7Q4
	 jOyXQwCpXB8lUxLpFm8mK2UUlr+V2RyFjP4/KjqkW8Rp89f8ApxDHul99+GXxf+VsC0hP
	 kcfAN/gUy/53MFNbMZnW2abhY6kYXkgibnBLJT4tXQ0BaoBkg1TfroFV4aiI/AUmlKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382076;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=AKTZS/jwQL57SEaUmR5JUiuGNJ9I5+yOdPfqUDrGelg=;
	b=IxMh/kO8Oy+wG1FvSDr39fh42OkZYeFve5BpvzEn7UJMUGUrCqWps38jVFVkV8uTVvWK
	 3yFYdQNQQUZQ17TrWOx7eJfgO5wS00naTesV3y4jcCZZ1gQ6KEhPG92U4OBH3PODqAM9j
	 ngAyDQ8IyM+jBDxzCQxwIwgXpLvGMmLU+AowFTNWSbrzr2GP2yFUO1Sy2iy7lIkjGYvce
	 4hy7dpprcPDEijnQMRmKuT1xTz/M/bEOVtOWiNOCjLd9Sz8Ri18neTQlFvrisoD9+OFtJ
	 Dcp5wwle4q/C70R6duCCeVrO7s1+rlw6em2w8NZH0d/fVPItW5eAa+I74tPc6jGdzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDUOFEn6;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FB2606A681;
	Wed, 16 Dec 2026 00:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FB2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDUOFEn6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797382076; x=1828918076;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AKTZS/jwQL57SEaUmR5JUiuGNJ9I5+yOdPfqUDrGelg=;
  b=gDUOFEn695t0JIwrmeAq9+uPcFajWLofHk0m0pir2NUHZYlcBAF7EHIE
   /QbgRkREZfATwX5adkz4pKW1KEbLKI2xBPw87a5NG2RbD7OpUa6BuF5wS
   HP2bxos9gdSIQ/zLBFNdjQrkyomqdMkswRx2mFdb1fW9unbXDgV9i/fem
   V+8yGAK46/Kn25WMez9U72R4yBxtnmW66abB8iT/IcTLRZ6+N/wkNt4qQ
   Qqtg1iiIuectTITZN1l+lAc29J2YHC8ULh8PVYHl5rByW4iMEr9R+Aa+B
   KU/OI1FfmiOrzKf/mqbtzSsEJVVCMe5KP20wShL2oIYqGJe/nQIKK2mjb
   A==;
X-CSE-ConnectionGUID: vg7NkZGPROKwYBoHhFlKfg==
X-CSE-MsgGUID: N+V1ODKMR6WY2nmvbayzTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6346596"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6346596"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:47:55 -0800
X-CSE-ConnectionGUID: SdSK3DjfTfKWnsxjM6iOvg==
X-CSE-MsgGUID: bRydSBRPQW6eAb548ou4og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17340820"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:47:51 -0800
Date: Wed, 16 Dec 2026 02:47:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
Message-ID: <ayHftEEAiiK_Qp8q@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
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
In-Reply-To: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 07:44:19PM +0000, Chris Down wrote:
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") the console of a target is called netcons_<target name>. Only
> 15 characters of that fit in the name of a console and a target made
> through configfs always has index 0, so targets whose names start with
> the same seven characters get consoles with the same name and index.
> For example, with targets called target_alpha and target_beta:
> 
>     # grep netcons /proc/consoles
>     netcons_target_0     -W- (E  N   )
>     netcons_target_0     -W- (E  N   )
> 
> This becomes a real problem once something is keyed by the name. The
> per-console loglevel series [0] adds /sys/class/console/<name><index>
> for each console, which is also where the replay trigger for
> netconsole is expected to go [1]. With that series applied, enabling
> target_beta prints a stack trace with
> 
>     sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'
> 
> and the target gets no directory there, so its loglevel can't be set.
> 
> The name of a console can only ever hold part of the target name, so
> let's leave the target name out of it. Every console is now called
> netcons_, and its index comes from an IDA which all targets share. The
> targets above become netcons_0 and netcons_1 and, with that series
> applied, get a directory each in /sys/class/console. The targets from
> netconsole= are created first, so cmdline<N> still has index N.
> 
> The index is allocated when the target is created, so the console keeps
> its name if the target is disabled and enabled again.
> 
> A target's console can no longer be guessed from the target's name, so
> the next patch shows it in configfs.
> 
> The netconsole selftests still pass.

...

> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
> -		 name);

Is this a potential ABI breakage?

-- 
With Best Regards,
Andy Shevchenko


