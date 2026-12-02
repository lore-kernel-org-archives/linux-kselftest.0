Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173365;
	b=ayWEJ6vL5+G4jsj0Z2b1fz/fK4fDoaDKBll27mlJnuYe7z3httYv3HugoMuf2/jzT/5v
	 mZEmtHbJOdXpXw9WfChn0Kl7hDxSQe5ikfKl7rzTYh+UP4llyjOfh5tmbZ7Mhk1tiMCv9
	 pNEuAcKJ4p3AxrBj05GPvONFgRdxpKk8R6HomuRVBarYlPEMtw6cykefDYYBtqA+TyY37
	 fyYCt9ihX3wz83B9I5kR0s4K5VS9OJJoibzeuBiTW/72VYNSNYTyX8jSYk0w5jYAzHk4X
	 S/8E3b8OEAYyU7nDbuNzY4CEWCX8y0oHCXCVJDwQAXK0dt6pr1Jb8iwgw0zMDtozjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173365;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dQqCIWEuuiDCtIOmeL756Q9RSn3nqqGDFVvrc8sEO0Y=;
	b=mwMJntHhtpC7/xvpZ1ltmg/dXtI45lO+HUvPqpYs8aT7ylQl71NSdH2sVJxEmEUtB1kh
	 uNkC8Sbp2XnE7qoR2ZO1oc1fn6mfBIA2DO5Ym+WmO+FNJ9JmtoMxacKNUzjl68Qlr0WbI
	 sDfmPEls6yhGkRALxjD1evP86fyZrsTIayo6D9V2VRHLHZeHjG/LinJ0beXpvcZmnrf17
	 RwXJAqaupEjGKt9TxsM9vPbIeXGEWFqeXJUShax9oKK1v+UJE72W69BCClZ8EI+M+0TPh
	 FKdrkRk6mZhKmtl8vuBmWFakUVrmvS904z+pMw5GC1oZmkqVE9alJrecPwgTL33p6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Ci/6BKFd";
	arc=none smtp.remote-ip=95.215.58.86
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF47C606A332
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 01:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF47C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ci/6BKFd
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7NbwcqYaOTByNRTvDzp4DYSwZqgQ26nHdudpWVYRe/4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796173362; v=1; x=1796778162;
 b=Ci/6BKFdVkeHqeBboWDTMiycNgYpKpbBcoseoK1fHGb+ecpM86WOnmj9g7dYBphsn5a/H2wN
 OjRBxSuAw0TUumx+B4vOyo+NAIGIBadOq0boUBIqPM++33lD6UYpycmRmQ2CCGV1mO0A7i8Kz2+
 kiq2uj+Mx4QWxT/IQJvnvPF0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 3f3287563bd806f3;
	Wed, 02 Dec 2026 01:02:42 +0000
X-Mizu-Trace-ID: 3f3287563bd806f3
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 09:02:28 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Cc: Shuah Khan <shuah@kernel.org>, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Ricardo =?iso-8859-1?Q?B=2E_Marli=E8re?= <ricardo@marliere.net>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] selftests: pass the timeout override to tests run
 in a netns
Message-ID: <aw9uJN_kMDAJbYU6@fedora>
References: <20261120-kselftest-run-timer-v2-0-9802690a370b@xs4all.nl>
 <20261120-kselftest-run-timer-v2-1-9802690a370b@xs4all.nl>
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
In-Reply-To: <20261120-kselftest-run-timer-v2-1-9802690a370b@xs4all.nl>

On Fri, Nov 20, 2026 at 06:25:28AM -0500, Jori Koolstra (CIQ) wrote:
> When run_kselftest.sh is invoked with -n, each test is run by in_netns()
> in a new bash process, which sources runner.sh again and then calls
> run_one(). Sourcing runner.sh resets its global settings, which is why
> in_netns() explicitly passes on logfile. kselftest_override_timeout is
> not passed on, so -o/--override-timeout is silently ignored for tests
> that are run in a network namespace and they use the timeout from their
> settings file or the default instead.
> 
> Pass kselftest_override_timeout to the netns shell as well.
> 
> Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
> Signed-off-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
> ---
>  tools/testing/selftests/kselftest/runner.sh | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
> index 45fb8ec38493..bbb2e61f323c 100644
> --- a/tools/testing/selftests/kselftest/runner.sh
> +++ b/tools/testing/selftests/kselftest/runner.sh
> @@ -169,6 +169,7 @@ in_netns()
>  		BASE_DIR=$BASE_DIR
>  		source $BASE_DIR/kselftest/runner.sh
>  		logfile=$logfile
> +		kselftest_override_timeout=$kselftest_override_timeout
>  		run_one $DIR $TEST
>  	EOF
>  }
> 
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
