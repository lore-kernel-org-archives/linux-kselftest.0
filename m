Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211017;
	b=uQK8ahud+AQGZpozalaGs3UQAwv1FpFkeGpmjT8Ho7nVcIvOzf6UjZwVAXFU+HZ9k0j7
	 h7Fs1RnHkPSsapB6ZLsmU4pCnHShE0nNjOMA1++Qxj8UjYfUyH2IJYcoY1VdTzXGAiv/h
	 ybZ9Ihwy40QRCmGB6C7gmtLHgHE7rF1aaz1l67sVrJbWUCu/ywfXYUM25KlYveBN6JucM
	 InlpwXgNWmGqcaBaXf4F5QC0/aKBDqCJrmXDxsCGqHAFWMfYYUVVNM6CnHxptjXXfV2sX
	 D6CY1TbCxiF79fHoPE3jvdXhWUMb+52pWeCuuonBu54Fh+/jHpsXub41B2YhsJT23lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211017;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GmUmyK9eCBiGFTgigIrt4qfSxrXmSIxODONbc/7coYo=;
	b=hcu0tkZog20t9KmXP50bK6hYbMsNr1prjl99wb8sVBD067gWj5gSKym2TFvRilCPcdgD
	 6HYdpjKgm1Loc5YAHYtlgGl3r2WGbrGllIYoXix+EXPdJnvqTaIwpiHasOQ7Kz+F4Aobg
	 qfOskLGaWtreGA81autC8P5L9Ii2LMqu1r17I9XLTxacOy1zBC9NPpis89HYIZmvvOcLk
	 g/jXpBFrjH56RVqjBVMjJxOgDHyE69eAMErjYIz/b0pMOKDMkdNZO5dwl3/YorHtGnffU
	 iCA4uYs2E9jojZLZRbTPM6VQrBsmc3mieHzrfFM+8yR7P5FlI/YN2mJySz0Sl1XUjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSZZLk1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B84160A2635;
	Mon, 14 Dec 2026 01:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSZZLk1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB041F01806;
	Mon, 14 Dec 2026 01:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211017;
	bh=GmUmyK9eCBiGFTgigIrt4qfSxrXmSIxODONbc/7coYo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TSZZLk1i/nRcFLDQYgBHCt0e87hz1X9DT4UPn5W/S9EzVTAx0OaK768UyMK3idXQA
	 GKC6g1G3A3JM+kry65DNZRb2O0tCmDe59hCNebc/BwAhc9RciAKZIABXuN0zBKQtot
	 M21Zo1WFim7anVrghzgj3R6XLY5Qu71O46wm/jvKBSSuDCC8eX2T+vqT5gtigO52Jg
	 A7/AQ2z1LDKmzG8AJ5NOgqJj0wpyAohn/njUy7xK4jdjVfrdLa4Lfxyjd2xzzncrX+
	 vxmllPToBZNfO6L2U/4pIaFUkI4pb9ylOgXU0VoZ0AYe238TLLNTbnemtKEULBx9N9
	 GDEijfMopoMCA==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 18/18] selftests/liveupdate: Test block accounting
 of retrieved tmpfs files
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-19-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-19-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099448.2127881.7186800300945049905.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=566; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=g6eMwohTfZcXtmK0RRQYkv+N9spxel+PS9ZgAMtJMnc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N3CQ2d9YRB1cdY+EoxDmXz0aXoOxwxZcGrt
 7WOGHXEKVSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdwAKCRC7dyhM23N6
 3phaEACISyd/ImXFwRfbhtG1RgUc+KD/Sor6JcPXU57YiNGjfDc3t0yUNW1jecRvDlA01Eq/rt+
 /8wWxa5BILK8e4jiAR39HreWYje53vK10b2PHiEaZAtS0t5FOWzvNKPfjYoYi5iNa7t9Bt9cyoE
 mNYlpiMiOI3ULr0zx69Z5rH8aNMihAI+ZdH3Ju0GSSBRwygNuarIEv3rWzFfCm8AMYzYukGAhpe
 gcWLAoMhOD9gBUJ4QZ3ntoYt6zKd442JGCz0F5ieHIin88G6BaPMXSdhTaXayT7djnqKxM0OkSw
 /GMkT+vGY2ldgLC2t8XnTrp30Mq4P/HL+AKywN2BiwiYL4T6mTfeoxjNp/FV/ZNTKTf8W8mNRkf
 /z7XI30AC68wKb1zArv+OS3vvywIgX26031f/CY817aXoUHcpfzYmC7i+/5e/OZds/r+px/Prjx
 2Nu71s3BxD30BrK4T8+UlS14VE/oLE05Y1Y0xCFcORDfLWFH4gSoLJt/NhgIRjUvj/00ZJJ171b
 7tam8QPzqcv2xlbuA4cymsQin87PwRuy2eGNYm1DSqCQFDezb/f2KNz8LXeJdmgTm9x9YE3cXgo
 PDKgFs0fqIHRQOl2N+6m6KySqTpvWtefCpbXcZZqV1yD286hnEVYzmzF8rNa6Ys/Myx4ngzBPL9
 N2o4Ce2ue04aiVA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 23 Nov 2026 23:39:23 +0000, David Matlack <dmatlack@google.com> wrote:
> Add test cases to luo_tmpfs for how the blocks of a retrieved file are
> charged: The file fits a mount of exactly its size, and a large folio
> that extends past the end of the file is charged in full. Running out of
> space on the mount, or hitting the memcg limit, fails permanently,
> leaves the target empty and nothing charged to the mount or the memcg,
> and the session can still be finished.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

