Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969579;
	b=0NLKXTxATkvrA2kbwYCPLx+0gKdCXdCCTO0lzPXof0uhJpMs9hF7fSZjTKO7vuB7r5JK
	 yXl88nGUo6WFHJutH3TUWZg1Or1KtOxVxwtG5Rp617TnZb54OH3ZwZwue4DaYrJSt+N9m
	 VF3LlTzlBY4E9N8jGTZcmNV9uu2V6f+PluVCWJ7Gt8t3PoASepR4v8S58PrHJ8sPhECA8
	 tINa/bGrjuu1a2uXDKwhumqmyFGjgm8bbM8pT7gx1uP3DSHa6Jrsw4OLk34h7onzHbFkU
	 PT687XFdj1M+dzxQLPfK9liSiVBbO7Zd2gYW5vhV050iwVSoMG0VgQ/9o2AndrbATRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969579;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tNueAAiYVIS6wQZevoqCA/5hTYvvVwfHdjk3v3Z/JIU=;
	b=i+fBqQy4HSFw7RH7ySPmI+DgvV9JzDRD/XaK6LEfeLESGgkr4utsr+SPU2EH3a+x3AJ+
	 hZiTLbIeitltjqKAtbuupnRXEMF3k/1Iv0AacOpnRZnW4QNSI79qfUfBeCHNOLB1dBRNZ
	 Il09y1gtTnOhcUKIuG+j0uzPPIqMuo7ZoRHoQsF2dp0HaLrY+cxLThiRtgtlUSvKZri3w
	 +yZgZ+PCsdSFKiLtkRMc5dCj1r8yPP1tjid14bDkUdkNU/wRnmiFC65KpKLWwgxeag5Af
	 MjivJ3AhxB7teiVyFdmT8kPNYaP7jIJ5MmfHsa1bCJT1k+tNjdyfBvqO6um7O7fashg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WVr9qGFw;
	arc=none smtp.remote-ip=95.215.58.103
Received: from mta1.migadu.com (out-103.mta1.migadu.com [95.215.58.103])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B55A606A6A9
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 06:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B55A606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WVr9qGFw
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qCZ4uzfBal4uh/e+Yca87UdmbiBU5eRpwAk7PYKjdm0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796969575; v=1; x=1797574375;
 b=WVr9qGFwpKfrSQVy5htUukSzch14uMuihGXDmHgxkGWubvgQUzWhdfr0HtgiCEVCZDt4tSIb
 79Kngrw4lUQ7ju1PspjoKqzILr9deda585ZHMu1rOKWRFCVm9UwGW1ioJZYvZ4HvTto+O1Vnyl6
 D2nog+C8BDak4bqEZIktz1NE=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f73f60d6cc864a2e;
	Fri, 11 Dec 2026 06:12:55 +0000
X-Mizu-Trace-ID: f73f60d6cc864a2e
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 14:12:42 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Wang Yan <wangyan01@kylinos.cn>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shuah@kernel.org, przemyslaw.kitszel@intel.com,
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: bonding: fix shebang of
 bond-break-lacpdu-tx.sh
Message-ID: <axuUDlCyXcZydQT_@fedora>
References: <20261211053509.544014-1-wangyan01@kylinos.cn>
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
In-Reply-To: <20261211053509.544014-1-wangyan01@kylinos.cn>

On Fri, Dec 11, 2026 at 01:35:09PM +0800, Wang Yan wrote:
> bond-break-lacpdu-tx.sh declares '#!/bin/sh' but uses two bash-only
> features: it sources net/forwarding/lib.sh (which uses 'declare -A')
> and uses the '&>' redirection. When /bin/sh is dash, 'source' is not
> a builtin (dash only supports the POSIX '.' command), so loading the
> library fails; in addition, dash parses '&>' as a background command
> followed by a redirection, making the test's 'if' condition always
> true and the test falsely report PASS. Change the shebang to
> '#!/bin/bash', consistent with the ten other scripts in the same
> directory that source the same library.
> 
> Fixes: 9150820c8830 ("selftests: bonding: use tc filter to check if LACP was sent")
> Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
> ---
>  .../selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh       | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh b/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh
> index 1ec7f59db7f4..8cf89d3928f5 100755
> --- a/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh
> +++ b/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/bin/bash
>  # SPDX-License-Identifier: GPL-2.0
>  
>  # Regression Test:
> -- 
> 2.25.1
> 

Thanks for the fix. This could be target to net-next.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
