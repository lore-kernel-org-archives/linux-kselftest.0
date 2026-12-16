Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453603;
	b=w38TEUbu62WAjyaqThddfQNipT1GPgx+bePlfSfXsxPZdn+9pryl2nUMnejxv4G1uXtQ
	 KD//OzU+gYuTO+r4+9fJ1oegS/6aP8aDshq4ORFyqOdsFtXc4hOrN9sn2JiiSt+XqXWzh
	 fZiVhTC5jC3nFijMXxR8+Pzj5XC/0whms+CL2lxrg42Fys7ZdRy2n1fQ/cm/SGDhyHqjI
	 xsFBph9yL8ZSBgbMLRUpLCmyGpPpWjq5xGI2T9Lb2hbIqdHcM8XhEg4vHGnyBA4DgOJe+
	 cThMb6wgIgs1wpMhpxG8jMtXvKImlFzMx7Zg6N0jWMCdbs8NvkT2xHegP7QmOlAlg0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453603;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6hKYGeBfbTuZHh8n41YUWbmNW5/4LEbinC9PXB86WvM=;
	b=EoYGAnikU0FkBzud+fLsb/TxuwSxrpS/46EyTT3P+AjrL/NlbwlxWPVaaDuphBe5vWbb
	 U+LCVQAIHN9iLFVN8Isxvttgw3+V0Yo0UPq/Qst+nGtn3rKGL9S7puzpHQ2fYG7AFliDb
	 aqE0k/cJGehu44FN+rXs7rjC6z2xGMqgnKKD7vM/ofSKtapumX6CIyzhfbvj093xeuupf
	 DHHVLT5gRbjeAla97OUesBjj+DG9/vDbdnJEuCmjLotRYsZ3ZF8aIg2RnM96DMyU9p4nu
	 cAWLhUB50LSJkImZEbQG3Sh/eqnMkgX2yXO2I5IG6ypulGUf/hagkg0joSMO1UuyeFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LinBQeeg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6151606A31D;
	Wed, 16 Dec 2026 20:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LinBQeeg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411CE1F01565;
	Wed, 16 Dec 2026 20:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453603;
	bh=6hKYGeBfbTuZHh8n41YUWbmNW5/4LEbinC9PXB86WvM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LinBQeegFcwKwnIWnbbCoG4SFa0qpW24noxvoMdH+ZG6SlnqWu4j8z9IQf4zg2DUH
	 keaqQOFeIkWVem6IkSN/Ltot3tJpqSWaOmNb9gbeXiD4HdfVTIYfQDkLChUb5r6bsV
	 7C+yn+E4VsYb9keW1BLv1rxeWjjtTiU6mbyN7hkLDzE5DRyTcrkezi9Pb/K9BpQV6e
	 VgoSZCSXfv4SeT5wYxIRcEGeBX4/IBmkIxvrVu3K9rd4OXEuAecDXr12cz+WucoRLU
	 /By3WR2xpLjtVMNoYDVuFqlEbzglAAl2wz+aL+QIi9Og0LPebAYSverG+MwUPa6n2K
	 T21x/s6HFRG1Q==
Subject: Re: [PATCH net-next v3 4/4] selftests: netconsole: check that targets
 get distinct console names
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
Date: Wed, 16 Dec 2026 20:40:01 +0000
Message-ID: <179745360174.3136.2124148552883837083@kernel.org>
In-Reply-To: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
References: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] netcons_console_name.sh reads the new per-target
  `console_name` configfs attribute and never checks that it exists.
- [Low] selftests: netconsole: missing distinctness check between target
  console names

--

selftests: netconsole: check that targets get distinct console names

This adds netcons_console_name.sh. The test creates two netconsole targets
whose names share the same seven-character prefix. It reads each target's
console_name configfs attribute and checks that /proc/consoles lists that
console exactly once.

> diff --git a/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
> new file mode 100755
> index 0000000000000..ce6bff4d54619
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
> @@ -0,0 +1,54 @@
> +#!/usr/bin/env bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +# Author: Chris Down <chris@chrisdown.name>
> +
> +set -euo pipefail

[ ... ]

> +# /proc/consoles starts each line with the name and the index of a console
> +for T in "${TARGETS[@]}"
> +do
> +	NAME=$(cat "${NETCONS_CONFIGFS}/${T}/console_name")

[Severity: Medium]
What happens when this test runs on a kernel that doesn't have the
console_name attribute yet?

With set -euo pipefail, the cat of the missing file ends the script with
status 1, which is ksft_fail, not ksft_skip. The only message printed is
cat's "No such file or directory".

check_for_dependencies() in lib_netcons.sh doesn't look for console_name, so
nothing turns a missing attribute into a skip.

This would also affect stable trees that take only the "netconsole: give the
console of each target a unique name" fix. Their console names are already
distinct, but the test would still report FAIL. On kernels that do have the
duplicate-name bug, the FAIL would come from the missing file and not from
the /proc/consoles check.

The other netconsole tests skip when an optional attribute is missing. Some
examples are set_cpu_nr(), set_taskname(), set_release() and set_msgid() in
netcons_sysdata.sh, and set_user_data() in lib_netcons.sh:

netcons_sysdata.sh:set_cpu_nr() {
	if [[ ! -f "${NETCONS_PATH}/userdata/cpu_nr_enabled" ]]
	then
		echo "Populate CPU configfs path not available in ${NETCONS_PATH}/userdata/cpu_nr_enabled" >&2
		exit "${ksft_skip}"
	fi
	...
}

Could a similar check go in after the targets are created? For example:

	if [[ ! -f "${NETCONS_CONFIGFS}/${TARGETS[0]}/console_name" ]]
	then
		echo "SKIP: console_name not available in configfs" >&2
		exit "${ksft_skip}"
	fi

> +	NR_CONSOLES=$(awk -v con="${NAME}" '$1 == con' /proc/consoles | wc -l)
> +
> +	if [ "${NR_CONSOLES}" -ne 1 ]
> +	then

[Severity: Low]
The commit message says the test checks that the two targets get
distinct console names, but does the loop actually check that?

Each iteration reads console_name for one target into NAME and checks
that /proc/consoles has exactly one line for it, independently of the
other target. Nothing compares the NAME read for the _alpha target with
the one read for the _beta target.

Suppose console_name_show() regressed and returned the same string for
both targets, and /proc/consoles ended up with only one matching line.
That could happen if the second registration were rejected without the
enable write failing. Both iterations would then see NR_CONSOLES equal
to 1, and the test would pass even though the names are not distinct.

The bug fixed earlier in the series is still caught, because
/proc/consoles then has two matching lines, so this is only a coverage
gap. Would it be worth remembering the names already seen and failing
if a later target reports one of them, for example with an associative
array checked before the /proc/consoles lookup?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797363782.git.chris%40chrisdown.name
