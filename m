Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237364;
	b=hWyJSlEDQyG4YXqOk9GBN2TmVDJWPn9te1skinfuA80RSydVtCyfIYivh/DZ+FJzE/az
	 Yn3zxU/wF4EKJ+vCn4fQ7wJrQiGs1nFx+faQ/KyTm7ZWogHfK9aKhR8p3ysrGrQthA7d2
	 dxvvRpGokhfk+2TGj0IJEZUKBSbBjr7vmXH2zrQvCW2YNiCN/sEDGd3rz/DjteDxecL90
	 kTP6u7rF5YELE2jX058nj8CCJufukxKe/kdl9nVwj7AciqEobus38hGfYT2xwVky9wRjT
	 ZRmL1zPgJCYIW+tufEZEmz4XGPa1Kr3D5N0DU7BntmMrEda8IzqNax6WluC/FyMLCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237364;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YpnLe4BVzLiZPEkX/+43saJAccE8TO9Ao3AlLPHrlDo=;
	b=ALOli1uV5xrsTRP2p90r/I5hzmLvjvGOos3onknzrEUTCKa8UrHbN8+VREKckvJh1kOq
	 M/L9Z/reo/ozpcwsRFwXcLV+dT9psKFw2t7kXaz967U9V8ASktjE4UeulFK91N3Dz098R
	 XHfwbXZtc8IRNhl041Xjn42QgfaH06BylrN67BrSfzN1IKNlCInP8tyQeb65k4HzOVSpG
	 EOKZu3ZzDxMOgH5Npd+4nzL+15ulX0HO2aWMxolM4FPsDp8CvMBp0fc7+YaGlI23KcQL8
	 NbZ+lNeFMe0OmZ6OnMvVxyDY+6hOC67BWOevf6UD14qWV/mKeGUcgKoGrUe++QCqlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pvEA2RvL;
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56383606A32C
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 08:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56383606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pvEA2RvL
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wt4+FISpAvzEHcWqui5dO1SGGRBQL9GKZdMbxBvIqiM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237361; v=1; x=1797842161;
 b=pvEA2RvLgGAjadKcHQ76ujWNUX88T+5XrGpr+/6EGgTnfMw6C/L5jj1RnyhOVCDXogOPVlAc
 Jzzyi02VV29A27i8nOvpnFTqz4IItPe7MCX0DAYtDfE8qXzc6+cQJtKW6rWj3lMZEqwf13KoLyX
 kkdVCF7NyOKDK5jYJbpx+wFE=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id faeb637ede2a074b;
	Mon, 14 Dec 2026 08:35:36 +0000
X-Mizu-Trace-ID: faeb637ede2a074b
X-Migadu-Flow: FLOW_OUT
Message-ID: <11f6177f-7442-47cc-b59b-41d2ecd643f2@linux.dev>
Date: Mon, 14 Dec 2026 16:35:01 +0800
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
Subject: Re: [PATCH net-next v4 06/13] bpf, tcx: Set tx_extra_headroom from a
 decl tag on egress programs
To: Tianyi Gao <tianyi@cloudflare.com>, netdev@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>,
 David Keogh <dkeogh@amazon.com>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, David Woodhouse
 <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>,
 Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern
 <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Alexei Starovoitov <ast@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Donald Hunter <donald.hunter@gmail.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, bpf@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, kernel-team@cloudflare.com,
 nh-open-source@amazon.com, Stephen Hemminger <stephen@networkplumber.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 "Remy D. Farley" <one-d-wide@protonmail.com>,
 Amery Hung <ameryhung@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Andy Roulin <aroulin@nvidia.com>,
 Anil Kaushik <anilkaushikwireless@gmail.com>,
 Demos Ra <demosthenes.ra@gmail.com>, Eduard Zingerman <eddyz87@gmail.com>,
 Emil Tsalapatis <emil@etsalapatis.com>, Hangbin Liu <hangbin.liu@linux.dev>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Joe Damato <joe@dama.to>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Li RongQing <lirongqing@baidu.com>, Louis Scalbert
 <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Martin Karsten <mkarsten@uwaterloo.ca>,
 Matt Bobrowski <mattbobrowski@google.com>,
 Michael Bommarito <michael.bommarito@gmail.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao
 <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>,
 Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>,
 Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Jeff Layton <jlayton@kernel.org>, Tianyi Gao <tianyi.gao@linux.dev>
References: <cover.1796916434.git.tianyi@cloudflare.com>
 <9caa82147903cad8fc443d620bd8810675fabc6a.1796916434.git.tianyi@cloudflare.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <9caa82147903cad8fc443d620bd8810675fabc6a.1796916434.git.tianyi@cloudflare.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/12/26 04:30, Tianyi Gao wrote:
[...]
> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 85fec1f38927..44cf8cf1fd28 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -2684,6 +2684,36 @@ static int add_subprog(struct bpf_verifier_env *env, int off)
>  	return i;
>  }
>  
> +static int bpf_find_tx_extra_headroom(struct bpf_verifier_env *env)
> +{
> +	struct bpf_prog_aux *aux = env->prog->aux;
> +	const struct btf_type *t;
> +	const char *value;
> +	u16 headroom;
> +	int ret;
> +
> +	if (!aux->func_info_cnt)
> +		return 0;
> +	t = btf_type_by_id(aux->btf, aux->func_info[0].type_id);

This only checks the main subprog, so a tag on any other subprog is
silently ignored. Can we reject the tag on non-main subprogs so a
misplaced tag fails at load time?

> +	value = btf_find_decl_tag_value(aux->btf, t, -1, "tx_extra_headroom:");
> +	if (IS_ERR(value)) {
> +		ret = PTR_ERR(value);
> +		if (ret == -ENOENT)
> +			ret = 0;
> +		else if (ret == -EEXIST)
> +			verbose(env,
> +				"multiple tx_extra_headroom tags for main subprog\n");
> +		return ret;
> +	}
> +	if (!isdigit(*value) || kstrtou16(value, 10, &headroom) ||
> +	    headroom > NETDEV_TX_EXTRA_HEADROOM_MAX) {
> +		verbose(env, "invalid tx_extra_headroom tag '%s'\n", value);
> +		return -EINVAL;
> +	}

The verifier parses this tag for freplace progs even though it has no
effect there. Can we reject the tag on progs other than TCX and XDP?

Thanks,
Leon

> +	aux->tx_extra_headroom = headroom;
> +	return 0;
> +}
> +
>  static int bpf_find_exception_callback_insn_off(struct bpf_verifier_env *env)
>  {
>  	struct bpf_prog_aux *aux = env->prog->aux;
> @@ -3265,6 +3295,10 @@ static int add_subprogs(struct bpf_verifier_env *env)
>  		}
>  	}
>  
> +	ret = bpf_find_tx_extra_headroom(env);
> +	if (ret < 0)
> +		return ret;> +
>  	ret = bpf_find_exception_callback_insn_off(env);
>  	if (ret < 0)
>  		return ret;

