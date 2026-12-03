Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323437;
	b=BXjVDfNbUpkvUU+FL1fs4EJ0S2IO8uDyC1MTUE9wFO2lpM8CJBxKI4i25pZ1i3OHNU2x
	 T0yqgh9KM5NaL4t2Wn7Xsv0QjGUksn4X3D8+1JfxZsr6Z3fYK0kyicjsf13gpIEUGkvBx
	 d1QVp2WvXj8laY3f8IlpuaBsK7/T648B1koVF3vaeXN8/Piv9HmzsD1G7nozGMfkznbf0
	 qY7240mrDUjBGUkmv2liWkxOEjTeGvIgMsNV94/pqmxXijofRjnmeuP55v3GU4NoSa39d
	 IdDcYeHYsqtPa0HhYvLCONLFOF1me7W2Z6lgC5geN0AQXIfwToWtROAgxMOK2/N7OdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323437;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RzScMblVRRBm3jz9HRgXemxKe9+86CynMUxRsPETzoI=;
	b=GizEUAFK7IEJ8lW5BMm734TfJdMsjcN7jPWXJKf5I9OVNQkAYz5EvL5rnwX0m6lWjONL
	 MBswsIgg96sDLcYnxgOxdlwHBD8evblKgN8heYLDb3JhPM7PCG6/WJEf1mGR3Zb4m0yrL
	 R0O/aw+lwqXnR0DELrq6vrcM0an3Ec+un2dkFspdoSRgwYHYs43zEXlTbu3iGAOgFgTXV
	 DvY9Dr9GJ6xqOiuJ55jgrjGJZQbsXKyDiqGRt8qmeADe4XKjdVk7ZiiK7bCqgxleY5PoN
	 EAo8NFu552P93yulUHj1GiodA7qyL+fXeJtD1kzw97FAcPWzyHoMiBmXXlxN6g3K9aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1mh6cDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C87C606A322;
	Thu,  3 Dec 2026 18:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1mh6cDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027A11F00896;
	Thu,  3 Dec 2026 18:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323437;
	bh=RzScMblVRRBm3jz9HRgXemxKe9+86CynMUxRsPETzoI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=f1mh6cDg6loA3RyoHJvOSWal0FVTgou8tl7Ie5P1l0VyxMgsh4l9IVQdYAjNpiEUI
	 /H5uyeWbxczj7m7xtG2Tj8aW0N7uq4dbdFIgdAIOv1WvOq6233OvsN6wsjW5Dr8+gO
	 XY1vx1LLmeaQ6unRy2Sfb+VQ15kmpVFgfMN7/RTWEQkGsXNsu82d1XyomXGjX3M18O
	 glyxZm25Q3rCvZoSiUK0C0AMVOH/wcsB8dhEnsNdupUAmO7LTTZfCWH8y0nJG9G8LA
	 oLrjG5PQc0gJ/goPziP7uchSSf7+6g0VYYNa5NzB54Ng9S5kjcMSAoc1HIkVp7kGMH
	 o+xVwnBynUEaw==
Message-ID: <9e8f6c35-4080-4751-89d7-bde7e7f8c348@kernel.org>
Date: Thu, 3 Dec 2026 19:43:51 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net] selftests: net: nl_genl_mcast: unload drop_monitor if
 already loaded
Content-Language: fr
To: nicolas.dichtel@6wind.com
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Anil Kaushik <anilkaushikwireless@gmail.com>, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261202-net-genetlink-sft-skip-v1-1-87cb0f64d522@kernel.org>
 <f47eb739-f42e-4d16-bd3a-14d7c92fdae4@6wind.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <f47eb739-f42e-4d16-bd3a-14d7c92fdae4@6wind.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Nicolas,

On 03/12/2026 10:07, Nicolas Dichtel wrote:
> Le 02/12/2026 à 16:41, Matthieu Baerts (NGI0) a écrit :
>> The bind_before_family subtest is skipped when the NET_DM family is
>> already registered.
>>
>> On the netdev CI, this happens each time nl_genl_mcast.py is executed
>> from the same VM after drop_monitor_tests.sh, which loads the
>> drop_monitor module via dwdump, and does not unload it.
>>
>> Instead of skipping, try to unload drop_monitor first, and only skip if
>> NET_DM is still registered after that, e.g. when it is built-in or in
>> use. The subtest already unloads the module at the end.
> With this change, the test now unloads a drop_monitor module that was
> loaded by someone else, and does not load it again afterwards. This is
> fine on NIPA, but on a developer machine where drop_monitor was loaded on
> purpose, the test leaves the system in a different state. Would it be
> worth loading it again at the end when it was registered before the
> test? If not, maybe the commit log could say that this is acceptable.

Agreed: it would be better to reload the drop_monitor module if it was
loaded before this script.

Here, the fix is small, for -net, just to fix the regression on NIPA,
and keeping the prerequisite that the module can be loaded. People
annoyed by this prerequisite can change it by sending a patch to -next :)

> Anyway, the fix LGTM:
> Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>

Merci!

Cheers,
Matt

