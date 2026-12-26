Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319935;
	b=ku4s59jw4T+OHp2tiYXzTT7ouwO1nh85XX+HWpmU21MQ1VgCXhwyrno+GuZuyEknn4FP
	 FKsIJJ/ngnluFWXMNQ4VakZtBPSUNMIS/PIgN9QCWaRRp20ZWahECepkJeCqYKPK7YtYz
	 gK32ac/FxwODAt3GuHAtPGQvdmsa8jPvXbAB+qO8DH14TQiwljBX8rcvoW4EZUXeRGw5D
	 SrLx+R1xI9a3fvPOdi8hAyc7e8cMHKtx5qAAgeCVSTAkpj6Pnr/cM+ednm/CFHW73Wzf1
	 ptE3MQ6oN6M+4gO344tGHsOSGfd5Pwj6dPntEwGArjZFvJV4vYWJQODmCQYQcuSMyVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=47EW3i+vGhWcr5R2QKmhOqezZHFXd9aYtoV0rZPkGCo=;
	b=a2IxCHyDNEgd6dC4UYTPQwTL+SFWzV/ExGT4R4Fe2HonUEMpgdESS0g7CYXw7etNOIOe
	 sbFGNes32xGbm1/aXZ2cwEd71sMTVrLarTzqCVkDmfj7Tz5OprbLvH9mGzQAruQy+f5c5
	 8aooPR3zBz2VTVdi41Az4fCqhi6+ZVe8HawpfkHjmi54BRXdv0H4UKAaRGtHM1lIIkKUs
	 CcxED+ZBOzWUT5WglQo5JLLQXKjl33Ii/lufJ00mT4ciAL8GhDEBZ1QJKmN9WGhnEkenH
	 xwgEZ2157E/YV83RqS+tdrh05FZUH3hTL+8fcpEGYHsMKMnvMjcoy+vX7duz//1yaSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoNzQONu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A41F606A31A;
	Sat, 26 Dec 2026 21:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoNzQONu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42DBA1F000D9;
	Sat, 26 Dec 2026 21:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798319934;
	bh=47EW3i+vGhWcr5R2QKmhOqezZHFXd9aYtoV0rZPkGCo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aoNzQONuJ5KdJV7ZfktNCnpTSQ7+RgoVqKj4WZOw4OxG35qIvQNahtKcaluKjoQYo
	 D4tQ4KOYjgCNZT4i2oy8NboOlB8PECozmpqWUtz3kpoIuPRxo3F23rBD8rgeJ+7ibb
	 EUsL+2YpxmXQkkJYitIasIXzOlJsZXqJOVdRKbBXczXPMkZbdazyoUWj19XDc/oew2
	 rmHha2j3nAV5BdGqB4fSQf/Oec/KJmT80stBiexvkDRpAEsODDhgVTaVT7Z+gk3h59
	 VNxE4oLCci28fkOY2QfXo2tKlU5C2iIppkNNf+3rmXHwNhD8yWbGzakmrMypJZdrgF
	 v57JjsWEKFDCA==
Date: Sat, 26 Dec 2026 13:18:53 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: pikaball <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Victor Nogueira
 <victor@mojatatu.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Subject: Re: [PATCH net v2 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
Message-ID: <20261226131853.24cb5a4e@kernel.org>
In-Reply-To: <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com>
	<tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 21:33:44 +0800 pikaball wrote:
> From: pikaball <pikaball@foxmail.com>

You need to use your real name for the Author and Sign-off.
-- 
pw-bot: cr
