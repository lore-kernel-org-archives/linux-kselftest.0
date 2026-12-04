Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357600;
	b=Mh6eAyzR5dXs+9WtrIFNYUzn06q/dG+WEz53CrG3TXOG0ewbi9Qhj3rWCjzxDaVZphvb
	 Z/x6/DmK23lhH2YCV3NM5/IDxlA3FuWavOVxoNteKptlw1dyF0S63SDd8JLlosB7zJLSa
	 o/m+cH+MYysp9ADm1WtvlyO/W/+8LwNrnN5Y6YP4fE4VMPX9tadoLYXcjEIDKesMERk4S
	 csOuBu5pxTly0DUrJfQPmfLdKLyy7qXqtVzxQdgYKA9wYBgR8tb0qIzU7cFqPXxWO7q5a
	 EomHYozv0wVcToap91LXZsTmkIYnNLPbKSwRniWwLTWQvO4n0rDoLvWjqTy8IrV1YBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
	b=1iYBdtgqTLp9oxcIN6YuhaN6sIU3NMajhcxZtoIJI3QfE1t5A+0awxb9ItEaVA7+ddeg
	 1GuQ5Pcmhg14D3UNaFCPvAcLCZyf3M8x1NW7neWzDLY8BZVwUYk2KqW33CEmPHEbjAyrb
	 6vT+WYr7AjcigjfEAzZ5/uJhAvs6cGlvUPS3wlEjxZBODPjbrhmZAIHu/NjHuTUiZfwHI
	 jNyGc2YBLR+FNkJUFaev/7ylbgjO4wqcSfuPZyBQsweCYvKElQSktJ/Hqgl4uDOyytdyz
	 qeqNbewkw+uGS6GHhIXZfI6x8no94Y8Jto9u9ofDDKL3aQirJsq8OR/QI+a3W0awS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78BE606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 04:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f06ff94acfso4009425ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 20:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796357599; x=1796962399; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=NLlrBV6bMjMuuwfqYwX2+aa7wpE1C8Kl9Qe6joNosDnIVdDsAAGzxKblMhOq0alFVg
         98AvHxu3vKrxJhBSmbmZS7h2cWrw65krvmY69OmbKsYUJYW1N47wwTjfEy/D5oa56bLv
         pb6100LI8N6ZZG66g3txUtmcBKh5Z848Ca5+YxIi3WGzFg+LS03A/5r8NlEtby6QSjoC
         02yTg0qgKL3F2Btdr1bLps3NkvEdwiqLJsI+Qo7XdthbaqRP17MCOuTeYNgoz+upWJ6k
         QokM3LNe0S18sIwXwYG3iWcsIgkjHxFAqNY38mRcw3YEy9USl5PoWL1SFhChn5pKAWQc
         UEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357599; x=1796962399;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=iieso/NKTj1nKme3wTHGDRv1oKKykhM9lLAHG441Td58hZocLvcC9x0bSGpm8uJal8
         j8hLH5j7KO2gFUu6maghYkYL8fKh6NfO+LKgZrMlMguCXyi73WezH8DP6W9CKS8g/ikV
         SpKav22SHqUmTftRkxrIZApkykvFHNcGefpU4qMzXyRlXMzJnd6QhAnUOa5tnyRdnkSK
         krTEM3usRga1NxLq4nDHyA/Lp5P2ieibdPejmVEMS+oT+TQH7Xis4nOQJCwsSbE6VMN1
         ulrXp+0lmvpx9t718LeKlH8D1vY75Sz29y4PWoZMxfTvbQDEzM502Lbx7zEk+x1FIBmI
         jihw==
X-Forwarded-Encrypted: i=1; AL+hErF8QrT4odDQajGpnPKY9YgyQokFBvE0ZA2g6YcSxJn2pmoW79lKl+vUSO4/xV8NyzxFGI8vPk6GwBzEInccYqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gcbrAfqpnOIZ0o1TflOna0IcL6fkb5rozIZQpIzl2Kbd8DLb7
	EWDYkEPgkE1zuJ/MRzB7SK/5aioHLlgyqxbL9EvX068S39LUlhGekUl6
X-Gm-Gg: AZFdTZfS9K73Prj/R394iSufu5GJZIfAi7tn8//ymUi0RF/l0dIarTmRj33XTYh8zH+
	l3dfVaLVTXdGGQIn/PqM2fFgGC9hDKNL+FTK1YOFLvcXRSIRIVa5YVxQV5SALrZhbUfqDAcPYJp
	ELdcL9NCzEawdtRPbKPcExGCr9WFysw5yQMbKCBnAQuUhUH6pcoMSp2EOS5Kh6cOIQg0qv5TwXw
	hn0xFJHGuq/UTMnqNFIDRqW7SrER4g67/UT3BSOiHW3mk2x5iDaVuQVC65lY/GG8MmKD8uyZPi5
	m67qcLVZQiWEK5AZJEGWsraLm8oA0K+DRGw5dn7rJoWyeiLil7PjESrCoEnbwvM/KsSVVusExSi
	wEBUSPNxeFDL7OnRnT8yAR0QEUBjjR89QGlGy0wDPM/vFgZsvPEilP2+dtbw/JvEywjwYgaZv1v
	xy6I1sMu9QPxlgln0rDHZCNSoT1pERzh2Kc3Th0eHvrIIK3gdETV7H1krdOcXR8Dla76xKvKCrv
	eyrHdoNnR7g1tgA6A9KGPsNUaK4Evg6+ACmPtUiDYGO6EdVMPxfGPLb+Bd9rVmshZAWlTeGZHJ8
	o7d5POomnx/cW/lXr5m2isAifSZ1q4733DK6RoCVQpRtaPxbogN7T5F7301ofbTvU6spN6vkYeH
	QPbCq1z9ZGhDRCkLBr/y+H/oHChRbTdrdSRU=
X-Received: by 2002:a17:903:b86:b0:2ef:e32d:b4a0 with SMTP id d9443c01a7336-2f1ba1a2115mr6466795ad.31.1796357598724;
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm642969b3a.19.2026.12.03.20.13.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:13:17 +0000
Message-Id: <DNBNMFYXZ875.S209ZT3GLW1J@gmail.com>
Subject: Re: [PATCH v2 15/16] selftests/membarrier: Check the memory
 barriers of each thread
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter Zijlstra"
 <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Aniket Gattani"
 <aniketgattani@google.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 <bpf@vger.kernel.org>, "Naveen N Rao" <naveen@kernel.org>, "David S.
 Miller" <davem@davemloft.net>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com> <20261127185822.158216-16-mathieu.desnoyers@efficios.com> <DN6E6AI3KW0Y.GIGIAPTDZFS@gmail.com> <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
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

On Thu, Dec 03, 2026 at 08:44 AM Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:
> Is this split acceptable to you? Or do you see a way to observe the
> scheduler barrier without kprobes on instructions?

Split is fine. I don't insist, but try get rid of kprobes...
sched_switch sets OWES_BARRIER in two cases. On x86-64:

  prev->mm    barrier after the store to rq->curr    hook
  ----------  -------------------------------------  ----------------
  another mm  write_cr3() in switch_mm_irqs_off()    tp_btf/tlb_flush
  NULL        mmdrop_lazy_tlb_sched() in             none
              finish_task_switch()

Another mm: loaded_mm != next.

NULL: I don't see a hook, but it's one branch.

Then read_kernel(), scan_function(), probe_sites(), sites[], the
cookies and the "probe hits were lost" warning can go away.
What is lost is the sync_core() check of patch 16 after a kernel thread.

tlb_flush is defined on x86 only. Hence the "?" in SEC(). Turn autoload
on for x86.

/* switch_mm_irqs_off() wrote CR3. */
SEC("?tp_btf/tlb_flush")
int BPF_PROG(tlb_flush, int reason)
{
	struct cpu_state *state;
	__u32 zero = 0;

	if (reason != TLB_FLUSH_ON_TASK_SWITCH)
		return 0;
	state = bpf_map_lookup_elem(&cpu_state, &zero);
	if (state)
		state->owed = 0;
	return 0;
}
