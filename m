Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775356;
	b=f4JjB3BuXbnBR9Zql4Dw/Zb0zLJfXxtXiqb/lbPk/6KeBXZsKL7qyfWbXYhPMT6eJPSe
	 f4zj6LapSHBTGkz+lBwAPqSYnNo473D1xe5lfD8N8cTal0Je795WqsUU6gLQ5BU2NV4bD
	 j52WErmJYj6rcT/iXgZ/7qUwZ7tMPoVQdCgDsHKAwpwJpADtWNxANGAI3hjOaQQjg7cPF
	 y9lgSk+B3+mB8sWoyYsFz58KoKeIwhL6O+NFAw5QdvDli4zNoE57QY1nzdQYF/uRbtnq+
	 HsFOrrGUqQd1z5j87R2xYX86jpeRVplopENMOdAXQTvHP/dGUBvcZTZbzUpnUPaW4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775356;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1A14RwMuIsVYoPkYSkWBiWtc33zVVLpJVV5OBs1P/Rw=;
	b=Mfd2Hsk3b/n1O6P1vAqyYvQmXgSFmhSGENPDaOdaxLJguMAKaeoOrR5ueJBKAvYL9KD6
	 3AOcPc+zVmycMccu64mF6Ju6T05EySdA3zzibyIvnLkPOVhDWV9aUxNJ5A+RY9qrYTpKO
	 FZKrVAoadpFdRyBGqJw3XZ0bQeFcMmIO2I32o/lKGkXuuKBZwEnX1QGecTPe5dmo04OUV
	 8YKlPbsPfN/hGQ5wMdfVyD1s4oAZ6fbNBOJw7G1ZzXIIsm/jzkVvGNnnxX03ino6ZIGzf
	 nmSpuZRH3up0nXl9FOz5RxmERMydkVtXrl6Wzp+ZKY6B5L3TLz7ZSCROzcWHDoFRZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TrJ2T4Ey;
	arc=none smtp.remote-ip=95.215.58.13
Received: from mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829BD606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 00:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TrJ2T4Ey
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1eH40BejDgjsHW7JWhzmTjP1y7pcqCZyouUJBg18T6U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796775352; v=1; x=1797380152;
 b=TrJ2T4EyAF8aAmKDx93LgfAogHMZEwOTpOaslTkNmEuwixSL4azQUAbN/7/7EUqjfJS91Ebc
 gy9exkbqtXoSzpKuCcSMhubvG0O48+snqkxbVPTXxVu9DX8qKb5dBRQdfKOzRJlUJ5lV0ZOrdA2
 RHIXUDeI077kSFZoowdeOKbk=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id ac210b1508e9a780;
	Wed, 09 Dec 2026 00:15:52 +0000
X-Mizu-Trace-ID: ac210b1508e9a780
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:15:41 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Wang Yan <wangyan01@kylinos.cn>
Cc: shuah@kernel.org, broonie@kernel.org, david@kernel.org,
	thehajime@gmail.com, rbm@suse.com, davem@davemloft.net,
	dsahern@kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: kselftest/runner.sh: fix netns mode for
 non-bash shells
Message-ID: <axidkBil8yjFIQXl@fedora>
References: <20261208131638.374679-1-wangyan01@kylinos.cn>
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
In-Reply-To: <20261208131638.374679-1-wangyan01@kylinos.cn>

On Tue, Dec 08, 2026 at 09:16:38PM +0800, Wang Yan wrote:
> Commit 9d0b4ad82d61 ("kselftest/runner.sh: add netns support") used the
> bash-only '&>' redirection in run_in_netns().  runner.sh is sourced by
> run_kselftest.sh, which runs under /bin/sh and is typically dash on
> Debian/Ubuntu.  There 'cmd &> file' means 'cmd &' plus a null command,
> so every test is reported as PASS, its output leaks to stdout instead of
> the log, and the namespace is deleted while the test still runs.
> 
> Use the POSIX equivalent instead.
> 
> Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
> Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
> ---
>  tools/testing/selftests/kselftest/runner.sh | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
> index 45fb8ec38493..91b05b0d6e15 100644
> --- a/tools/testing/selftests/kselftest/runner.sh
> +++ b/tools/testing/selftests/kselftest/runner.sh
> @@ -186,10 +186,10 @@ run_in_netns()
>  	fi
>  	ip -n $netns link set lo up
>  
> -	in_netns $netns &> $tmplog
> +	in_netns $netns > "$tmplog" 2>&1
>  	rc=$?
>  
> -	ip netns del $netns &> /dev/null
> +	ip netns del $netns > /dev/null 2>&1
>  	# Cat the log at once to avoid parallel netns logs.
>  	cat $tmplog
>  	rm -f $tmplog
> -- 
> 2.25.1
> 

Thanks for the fix.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
