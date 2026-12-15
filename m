Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301310;
	b=LOuyluZ3yh49udqlkJtZoLWDGByD6maf6Dm0QCjaA3pfCM5DeXSG1JUEvlmKGa9dcRn6
	 evgFpgmD455YJ71XRGcGZS0FlFuT6y48yUEYiPB/21M7qvgsdMpGi6JGG36tQuc5qhjjD
	 DDZf43e0ygMOqrCTayZUp1gNn4Ygu477L0bqI8Wi7E0uBvczo8biGm3rg2vYKSm3tBm5w
	 hI+LapTha/zKssnWYcIhFPXwSEsZSiXpGXXOzjXy3im26u0h+avkAo73qfyOhSchySmGb
	 3tO6rbsBpljOEIe2HM8FPTkCxxx2D9T7xdIK4jhTaT5Uzj2amS1chkEqrebB20SdWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
	b=Bl7Rbzk9ho8ZG/ceYd8ctwEljBwP6BC5qLXQgy5FoYe0hmGVAPEEfZrZYyExXwmzbuHK
	 01VdZFDkXOT0Hs2W//lIIsNXT3Ykxn803LDZKuaIThGgg2/Ru5evW56S0F7EdyRkUcDyu
	 8rUWwq2ljnQkGt/2daFppnxpsYLlgdRz27r6SPlXXOKXdz+pgQKBJFEmU0+TsIAJv1ecS
	 QXXzkrL8VVPbu695jQOioKl9yUKgaTWB8YWMYfxoRxPvESjEgPaFASikNmUwVh8D2S6Hy
	 B/XusQ2U3dLx0jRpasPoba9E/mvTRL+dTvB5LhsQq9/zM0KydDozQf63R113/YvtMJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFOc9Pqf;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE73C606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 02:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE73C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFOc9Pqf
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so38660685a.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797301309; x=1797906109; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
        b=bFOc9Pqfyw88/pBtOjSeWmz4G2wqgVIFdYFSAywOS2NxUsoIPFsS5Kg3rg6IfaYo1W
         nghaZjtqPSfr8DL+TfF+4XwBAuss9x+ia4ZB2i4dnWkIJY99GQqjAl3CiYj0Zd/4yo/k
         p80toNaOvGyJgwyXwKOKxSmzCAsHbVYKgBCJekvBXXFEVzZe57yhRVEfU5SfyICFRdH0
         O+YSZYDWuA3t8CssNDkupz0/FFgy7t/HYHZGUCIQbCjRFEjrxSo+G9EUVvUoOBD/UPu8
         uD4bdATMwkIjjJjgXi8lter9Fx0Lnk8Hj9Q8nj2v5JYYFsw7P1NC2IH43PqJlZ78XYFj
         yj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301309; x=1797906109;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
        b=ryKFz5OiMFoSKEfUvX6dkoG0wGu2SADAXr7HxUyXjUOFd26NRiPFJjzWyW44cSEnKR
         SPhq2ChcE50VcOLyj5P9r2NIwiedkdsWFPiiNZox5boDAkCOUxmdJ/Mq2V8L0qTV+i6e
         Gs7SRf9uf8wGmtotEeYMWXQUmRpTk5/jeOe49dBaFSneWxGoWRDV5xDfu1+bkU3vB46S
         LsQY9/f1MSfHVSjih1isDp1AAT6pK2vnOAQPi1A17mTgVvsy5IbE2Zo2ssHCZ5KcpF2l
         Ym338kOgFglKfty07IuXvO7EbIBD6I1Ln7UQNa4fRIuwxxqEWhiAASXC6mskmewh2i8i
         yyUA==
X-Forwarded-Encrypted: i=1; AL+hErElzBrxFcmz3WcG34a8evg7kqV56ATp2tQA4JvbsjPNKDVmg62HI9/09sqcAOcKtZWwucr2V7+KEAGEB8890iQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eMYxlU2F/YLNxOLrBsjmcU/UXxgQwkwYXzJoQhK+r8JPTfHUi
	BetriJWQk8UAWGtIn4OXOFkTpP6HIX4v+KCoKwyEKr3wRKflNdJtmc41WAjWBddtvZrNGs4AJa7
	Tpw4qBn5biA==
X-Received: from qvbme7.prod.google.com ([2002:a05:6214:5d07:b0:923:e1c0:9c26])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:471f:b0:94a:b3de:28b7
 with SMTP id af79cd13be357-94b0027e5dcmr1724473785a.53.1797301308528; Mon, 14
 Dec 2026 18:21:48 -0800 (PST)
Date: Mon, 14 Dec 2026 21:21:47 -0500
In-Reply-To: <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207213652.1989-4-xiexinet@gmail.com> <179693874679.3148.16785131524602559735@kernel.org>
 <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
Message-ID: <willemb.34976ac9d67fe@google.com>
Subject: Re: [PATCH net v11 3/3] selftests: net: hsr: verify segmentation and
 ordered forwarding
From: Willem de Bruijn <willemb@google.com>
To: Xin Xie <xiexinet@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com, 
	qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev, 
	bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com, 
	liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com, 
	lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
Content-Type: text/plain; charset="utf-8"

Xin Xie wrote:
> On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> > Is the order that verify_udp(..., input_order=True) checks here
> > guaranteed by anything other than timing?
> 
> > Is one second enough for the cutoff phase?
> 
> Both are timing margins in the test, not kernel behaviour. I have not
> seen either fail, and the test passes on the netdev CI in the normal
> and in the debug build. 
> 
> -- 
> Xin

These are deterministic test synchronization bugs.

Please make both deterministic in v12 and add
> CONFIG_NET_SCHED=y to the hsr selftest config.

pw-bot: cr

---

- Local batches 1 and 3 are transmitted synchronously in hsr_dev_xmit(),
  whereas SAN batch 2 traverses veth_xmit() -> veth_forward_skb() ->
  __netif_rx() (drivers/net/veth.c:326) onto softnet_data's backlog.

- On CONFIG_PREEMPT_RT (which Patch 2 explicitly supports) or when
  booted with thread_backlog_napi, use_backlog_threads()
  (net/core/dev.c:219-229) is true and draining always happens
  asynchronously in the backlog_napi kthread rather than inline at
  local_bh_enable(). Even on non-RT kernels, ksoftirqd deferral under
  load/debug (especially when gso=True expands 16 aggregates into 512+
  veth frames on one pinned CPU) breaks the 100 ms assumption.

- If batch 2 has not completely drained within lab.observe(0.1), batch 3
  synchronously claims earlier HSR sequence numbers and fails
  verify_udp(..., input_order=True) ("input order differs"), which also
  aborts all subsequent ordered test cases.

- Fixing this is trivial and removes the sleep assumption completely:
  wait for lanes_hold(caps, expected, {5100, 5101}) (bounded by a
  deadline via lab.observe()) after batch 2 before sending batch 3.


---

- On CONFIG_PREEMPT_RT (which Patch 2 explicitly supports) or when
  booted with thread_backlog_napi, use_backlog_threads()
  (net/core/dev.c:219-229) is true and draining always happens
  asynchronously in the backlog_napi kthread rather than inline at
  local_bh_enable(). Even on non-RT kernels, ksoftirqd deferral under
  load/debug (especially when gso=True expands 16 aggregates into 512+
  veth frames on one pinned CPU) breaks the 100 ms assumption.

- If batch 2 has not completely drained within lab.observe(0.1), batch 3
  synchronously claims earlier HSR sequence numbers and fails
  verify_udp(..., input_order=True) ("input order differs"), which also
  aborts all subsequent ordered test cases.

- Fixing this is trivial and removes the sleep assumption completely:
  wait for lanes_hold(caps, expected, {5100, 5101}) (bounded by a
  deadline via lab.observe()) after batch 2 before sending batch 3.




~                                                                                                                                               



