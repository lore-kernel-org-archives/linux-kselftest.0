Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830041;
	b=F6EhGJUZwzjCL7SSk8dOc6ZU8Fio2jnC+qC364Fo7v+3+5a9Razb1zzv7aUCmPLT6COB
	 TytXxjHHP6nOlkvOhGesiQQxaAGvan3n96RDmxanOw26afLZHh2wNlxkBL7hh1ILts7UP
	 /HvEVbEta41shgSk6OwKYkSGlCEo9POc52gidfeT30HcHao5gYBtWP/Qg3m7tAbXKF7au
	 4iyUYsSb2eTXUQ1teqebrSDzvRL02UonLB4hO0Q3pJqWGDRuPbozWA0HLZmIK8Ejp78Tx
	 5I6rQvViPqSeXE/5Faef4yrcEgWkT/UYh+j4oWlZkVECSyRy371zxAlZCGBsnJxJG9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n7dlSsvBtb+qhpA4Mu8cvh2xMx4xpxJER7qghn2iecY=;
	b=ZDG8OnY9yl594tMB1sfETD3d1/Fen7ZbZAeoO9ED+n83DYo4YxM1yelo9jJc4clux7K5
	 yHeo4xENViwISMX9QG8tLt31dBpTfbaD3/iljvUi6fwrZt6BVux+XRzRnCUBBMXCjLckK
	 TlD0qmRVS+a019v8wA2PjYDng3O+EAbZDxB8DZ3CWz3hHAvQeiMRlNtS2qDDgnaw4A7p3
	 6vEW+wksNOU2A3lSmM2Ro6zGoKsv5eGafBYh9eCN6WL0zoJJxbMdXltcTrvpm9sHVGjfE
	 NctpsUib+E52sR9xIYDCzYaK5JB7oxzaQG2/p6uhopLzwQ23qSc6r5B8bO3MMOGJq8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soKL806d;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E450C606A334
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 15:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E450C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soKL806d
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so1487668eec.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 07:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830040; x=1797434840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n7dlSsvBtb+qhpA4Mu8cvh2xMx4xpxJER7qghn2iecY=;
        b=soKL806dQ/B48pVC+DoHLtieG3Bpu5KkvKtrbqjOv+AabHWIVl2wm3RoRGCHAPPS4f
         NHc6Qfv3tZ8vqrkVfksWylE1hkgS8y+6v25h7IPnV6dKFQ0qkV/ycKghvWvAGkJQyL3R
         7KD501vskMuJEvpiZD4cTRp2Y3EpeqbEQ7Gs7oMK9Xyv67xR35au2casRX3dl24Hs7ib
         W4HrGBchVo7Yiit1xSxaLh6QCO1TrH+sGqdJFNJuOIOadv1RoX4wh5v49djhGobgXox3
         qV6vjgBpJmttZeUt0GcMseOscaljmx2EXz5Oemlo8rMn//SBeI1A0LhuWoyI9cJ/5Ysz
         IZTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830040; x=1797434840;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7dlSsvBtb+qhpA4Mu8cvh2xMx4xpxJER7qghn2iecY=;
        b=ZNGJK9TKtYK5PDeR0nhQcWkxmXKCrNLfhkvWIDVrkxbiEzX9EbuAEMFuxZnnQobHvw
         /d9mCzF223Kk8lhZUAOROnU2HmRAjj44ReqpXfNLDkJuJlcqaI9p1c41nua7jlR+4Bng
         srszgljTjQsNncimloYCLDzY4rnG7XzNNlzZdcjOtGTzBtCcOcdYWpwjRm2OWpoi3Su4
         x596plKpmLxGBPpbditNll9hJFGn+wnhm1uJDhSWJMzdc7bRR0QQjG6+kSqpb+xeiVgy
         2yrPnUjccJjAErYqFas90Y2720E1S+6X6C9quo/IrIKQFW5s5158e0hSdcd+f4pfe4p7
         LdSQ==
X-Forwarded-Encrypted: i=1; AL+hErErPfwniwNrE+OBXzOSTn+Un8e+GSQQVpzlWLMUKB+8Ha498vMwcWb6/b1rbXgPmYFgidwM8tjYVNAFUrEyyvg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CYJSuvq39WDMOJrZMGEyFu296rgjEEF9etdYHu9RaBz1CP0jd
	ooMR/VXp2gQB7tBwLAx9DHqKP8quq7iESiwnf0v6dldC4q17Y1dVGKDO
X-Gm-Gg: AZFdTZcP3MzjhXXOJA4St3KCPv1/2C2saqwqXAI3xEr9IE9aq9RKLNYVv0nGc+42d0R
	B7Yv8pHczEFkTyWPLJiSFaCKH3+4M0Nknf5pRCP9YVlojl9k4KaxdZA1eQLNIt25E3zrMYR5Mga
	KeyePzltNsXsc9rU3JsbASLsAdbdgpcYRipdo8d0DHBKH9736t/P5Mo1MI9N3vzegfhLUsk5p0E
	EnYtSOXiSpl7yIfp2HaHKT223kLq5V6ENvnCXNsJ6Y0AOFMGtS8aUgoHzrzPdcmmD6uz1fYyLj/
	dgiNQgqfbOEKcHfKeldRPKRSNnKDMZI8l+UfilFwaCYK1zsm28fqMqC+FktxcRC+CmZkSeqQdbG
	Ts2J+pmuR/erB4HfapG+sWwtp+PDYiZ4XTNiWqJGA0Ekez+Yk11n2TUrk6UkuznZ5NxWbYCLh5L
	1reMVay31rj+zbIiPw/t0Q2n0HA7dI9wwINd8yqPkZbsYauNbQSqITwWkh3OyVYuoMQy//rkVLU
	lE5NvpL47M0jgBDkdeXN9tnPuUALxX4SwreDu3Wt2w/kPgM94Nr241NGaN3v1BCA9OtsgqRzZ4T
	zdqdyWAFNeolor3RE8P9AtwE1XkpZVrQM/qZYJadOBJ3RSLiiqe4L+i9h1O/
X-Received: by 2002:a05:7300:e60d:b0:389:c43e:5e0a with SMTP id 5a478bee46e88-389c43e61f0mr1896584eec.37.1796830039900;
        Wed, 09 Dec 2026 07:27:19 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::1205? ([2620:10d:c090:400::5:c753])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm12121214eec.29.2026.12.09.07.27.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:27:19 -0800 (PST)
Message-ID: <8aacf729-15a5-4fca-9e53-e04ff6d178db@gmail.com>
Date: Wed, 9 Dec 2026 07:27:18 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/2] selftests: drv-net: netpoll_basic: report
 the number of polls
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>, Matthieu Baerts <matttbe@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261208192840.2808568-1-joe@dama.to>
 <20261208192840.2808568-2-joe@dama.to>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261208192840.2808568-2-joe@dama.to>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 11:28 AM, Joe Damato wrote:
> Print how many times netpoll_poll_dev() was called, to show how much
> the test exercised the driver's netpoll path.
> 

So just to clarify, this would be the count across the entire system, 
not just the DUT, right?

> Signed-off-by: Joe Damato <joe@dama.to>
> ---
>   tools/testing/selftests/drivers/net/netpoll_basic.py | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> index a4dc68c828cf..331cdf46edca 100755
> --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
> @@ -290,7 +290,7 @@ def do_netpoll_flush_monitored(cfg: NetDrvEpEnv, ifname: str, target_name: str)
>       do_netpoll_flush(cfg, ifname, target_name)
>   
>       if bpftrace_any_hit(join=True):
> -        ksft_pr("netpoll_poll_dev() was called. Success")
> +        ksft_pr(f"netpoll_poll_dev() was called {MAPS['hits']} times")
>           return
>   
>       raise KsftXfailEx("netpoll_poll_dev() was not called during the test...")

Reviewed-by: Mohsin Bashir <hmohsin@meta.com>
