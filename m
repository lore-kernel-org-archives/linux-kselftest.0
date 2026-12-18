Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598852;
	b=Ed+Txd+lTLKmbsfueqLj3JjECdlR8u1SYNyWq35C8MK//JlUgB0U5YbNKJjmdOqwN1cO
	 oGhK0TbcHle+wGUE0YC3We9ojfuYlRw5NzOR5n7WuLPbODchBRIBNSuvNBzuEYS6PgBEn
	 XaTkgRQ7B+ozdIVNr+FNiW5Ge4VreS5PZlxcFTCwzuhLrRuJv1l8mYLj7Rq1Hf27z/AqE
	 iJ5C1rS9LgscKNAvkdn+ztRQLdnunX13NGk0oK8LMcMv+nq3C58jT4qKuJ9DsRv9D7dbt
	 0KGE7oaPBJfdo9pmzh87C/sUBiRedf11BzORy7nyBbeYCLHGqUn6T7YflwnxGKOkFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598852;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ehP/1OC1eQELa/rd4SVIR2YKymiFRwD3QACcph/1sb0=;
	b=fl1zkgUaKB2iEN6A1y3Mmt6hGHa4fSiGXvKE/BuRYGI0/som4My6KxspgWuG3Y/erdRW
	 AU8Le5/6JjL94QF/FTPTQzqLxmnwFjAkGcoypYAB9sSRbm8ul1N8Nv65n6+rt2pC3fQ8q
	 zDmADknj6lpSnWzIz2KIlzv8WwnHOQQheEIWzqQMi8ont75UQjXdh7WnrbDjRT/AorL4K
	 UwKVH4zd45cVKmZ4VuSl7zDalMkg3VKGTvDOhljIswZNQ9TkFbLpofAs7SDoX2ck7U+H+
	 ezsZqjmNctwPAb4AZ48HkH9FqkxBJCzlTylhozif+dcZ7Z2paDQDLT4vE7HKANthr1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=obaFX6Hk;
	arc=none smtp.remote-ip=95.215.58.84
Received: from mta1.migadu.com (out-84.mta1.migadu.com [95.215.58.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6683960A2600
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6683960A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=obaFX6Hk
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5iRp3hV0xGNM8HZEds/Nj7iIPpWHX7Woaisi8M1w85w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797598849; v=1; x=1798203649;
 b=obaFX6Hkb0qrw501j/afdUEwQ6Mj/wLAOTaa3O0yf4PVJWje3fQo25rsLkHmwy9B+cLBldlK
 fb2m+n01+9VvyIEUuNVi0StiFHb182o7O2s4sWbTQr61UU+j+JpGmPmGrC7JxMdsUF0j5+eUg5d
 RMg+GbzloFkXJ/aGbux2VnYo=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f4fe879616ca3e22;
	Fri, 18 Dec 2026 13:00:33 +0000
X-Mizu-Trace-ID: f4fe879616ca3e22
X-Migadu-Flow: FLOW_OUT
Message-ID: <21635ae8-4289-4d63-8c32-78e3811b852a@linux.dev>
Date: Fri, 18 Dec 2026 21:00:18 +0800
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
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
To: Emil Tsalapatis <emil@etsalapatis.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>,
 Michal Luczaj <mhal@rbox.co>, Mattia Meleleo <mattia.meleleo@coralogix.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
 <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
 <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
 <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com>
 <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
 <CABFh=a5np8-9gRD2TriW=VqFo1QgR2pwOoCUyr3ZY3KEi1vNKg@mail.gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <CABFh=a5np8-9gRD2TriW=VqFo1QgR2pwOoCUyr3ZY3KEi1vNKg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 2:50 PM, Emil Tsalapatis wrote:
> On Fri, Dec 11, 2026 at 3:39 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
>>
>>
>>
>> On 12/11/26 12:22 PM, Alexei Starovoitov wrote:
>>> On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
>>>> sk_skb verdict and sk_msg have real users, so I'd rather not disable
>>>> them. How about disabling only strparser here, and fixing the bare FIN
>>>> case with Eli's patch? The rest of the table is not strparser related,
>>>> I can resend those fixes without the strparser parts.
>>>
>>> Can you disable most of the sockmap and keep sk_skb/sk_msg only?
>>
>>
>> The map itself, as a container of sockets, is stable. What is not is
>> the sk_skb/sk_msg progs on top of it. They run on several protocols,
>> and TCP is the one I know is in use.
>>
>> So my idea is to disable the parser plus the corner cases below, and
>> fix the rest:
>>
>> bug                                       this patch  how to solve
>> ----------------------------------------  ----------  --------------------------
>> 1: copied_seq passes rcv_nxt              gone        -
>> 1: recvmsg() moves copied_seq back        stays       fix (few lines)
>> 3: empty sk_msg blocks recvmsg()          stays       disable empty redirect
>> 4: UAF of psock->cork with two senders    stays       fix (tx mutex)
>> 5: old data after reconnect               stays       disable reconnect
>> 6: redirect locks child before accept()   stays       disable redirect to child
> 
> Can we try to make this case work without disabling the redirect? It looks
> possible and is needed if we want to use the sockmap to bounce data
> between local TCP sockets.


Yeh, same issue happend under bpf_iter_tcp_seq_show and tcp_abort.
I'm think a thorough‌ way to cover those issues.
> 
>> 6: map free locks child before accept()   stays       fix (unlink without lock)
>> 7: apply_bytes after a partial redirect   stays       later, not a memory bug
>> EPIPE on a bare FIN                       stays       skip empty skb in backlog
>>
>> Disabling the parser also makes 1, 5 and 6 easier. The copied_seq
>> accounting between read_sock and recvmsg() is gone, and so is
>> strp_done() on a child.
>>
>> The parser patch stays a single patch for bpf. The rest of the table
>> comes as one series after it.
>>
>> I'm fine with cutting more, but that needs more input on what is
>> still in use. UDP and af_unix are the next ones to look at.

