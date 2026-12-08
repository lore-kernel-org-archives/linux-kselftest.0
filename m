Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715164;
	b=PKsD9mtd4NCJWRrT70Ifb3ZQ5Iz5D1N5mV/GoFgQqIhPGXQADqifv4UZ81JxsLM6WAZE
	 AW5ShLue0KyDji9df8q5pKKfqwYU+8xEzHSEJIWZyv0h6IfDnTvns7ZT6Iy7JdrQBr8Zb
	 xcyUU/pAGIUqo8oCiPrsLbqdXzp8wZ/3FPKO06b7xmTGb3kfIDpiZoM1uDYlM7N+FMROf
	 6BY8K6W1SJm9dvHtLeTvrcU7R7MTraWaxM7LV3RynYLLzlYlFlwF5ARFKsvNZa/m4YNtN
	 IS3kdhjCUYLp8QvMt7UPOOh1Wnqpk0a0QMm/D1oZOkNzro42+SFhWN/7D4x+nGdMwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715164;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0HybB3yNfQ2JCadpMIK7brCm14bLGjghTvWfiPte2k4=;
	b=QYMqq3Ecc0hyqbMWEoeMY3OWu4+St08SzLLkrJ7KpCybDV+XlPEdEKOoFyKetFMp3o+c
	 Z+LB19Et8XQavjEuys36stxuK3wDElZYUolWPmEBPzLTiGI4AmkbOfp+sS6GaL59Svifw
	 1qJFtsjmERr8LtfkOfHqsu2xPPufaT5qCbqBcH9k8Ov3cmneHoAWp6Yo2DG2hzJoZ4k/R
	 GDCOTc+X0t6o8onSAHteqFMrDX+GAf+/unYExbTjUY++jlzptuQKLlUU4Hutr6q7Vksqm
	 EpfxIYxlkTctNwpB9DbqFhnXyj9OR9Y36xhKXaMVMSsT4/3V9W+0HAYIWWfjWMgNaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jtwllF+w;
	arc=none smtp.remote-ip=95.215.58.59
Received: from mta1.migadu.com (out-59.mta1.migadu.com [95.215.58.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1444606A334
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 07:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1444606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jtwllF+w
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Naxe3XsOYOs72ZwppRc7jU4HFQu7QW1YvZgPe3NBILk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796715162; v=1; x=1797319962;
 b=jtwllF+wCh5l3nWtMywAXa/nF0EIFWMy55LpkJ0OUw1OfKR5YSkw3T9vr82h7G7CPWUJZ0Il
 OS9jnxQyFsz3W/Qw0nQbvEFvaZNdXjW4YEKHplTiqQagyeEYM25hPApaCwC6+sbRBC0mmGPr/uF
 hHm6M3K64pP9uwZ62IxrlxfI=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c33775679eef33ae;
	Tue, 08 Dec 2026 07:32:41 +0000
X-Mizu-Trace-ID: c33775679eef33ae
X-Migadu-Flow: FLOW_OUT
Message-ID: <8e02ce6b-a999-4ac7-95b8-4ed05e463043@linux.dev>
Date: Tue, 8 Dec 2026 15:32:21 +0800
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
Subject: Re: [PATCH bpf] bpf, sockmap: Disable the stream parser
To: bpf@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>,
 Mattia Meleleo <mattia.meleleo@coralogix.com>, Michal Luczaj <mhal@rbox.co>,
 Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261208070355.151149-1-jiayuan.chen@linux.dev>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261208070355.151149-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 3:03 PM, Jiayuan Chen wrote:
> The stream parser of sockmap keeps producing bugs, and the fixes for
> them keep uncovering new ones [1].
> 
> The parser has been there since sockmap was added, and a verdict prog
> could not be attached without one. Commit ef5659280eb1 ("bpf, sockmap:
> Allow skipping sk_skb parser program") dropped that requirement, a
> verdict prog alone is enough now. We are not aware of any user of the
> parser today. It also clones every skb, which is expensive and does not
> fit sockmap's purpose of forwarding in the kernel.
> 
> Mark BPF_STREAM_PARSER as BROKEN, so it can't be enabled anymore.
> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,
> as it does today on a kernel built without the option. The rest of
> sockmap is not affected.
> 
> There is no Fixes tag on purpose. This does not need to be backported,
> older kernels can keep the parser as it is.
> 
> The selftests that use the parser are removed only to keep CI working.
> The rest of the cleanup, including the kernel code, will be done in
> bpf-next.
> 
> [1] https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/
> 
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>


CI failed. I didn't run the tests after my last modification.
 
pw-bot: cr
