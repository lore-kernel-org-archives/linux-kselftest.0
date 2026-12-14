Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211003;
	b=he2QbLInS93WAdYtpMJR8fkTf7FVOWtBGpa00HYl7gVTI8obnQ0k7Vit7xodLP4co13i
	 ELwyAJ9+n+lmtNeBClfEXwO26w8vEAjWz6qhgwoD3uiDwMyVLBxIhmPiLIxP4jlXm0PhS
	 r9PNLL++YX5++1ofSgGC3PaKP07WTs93NDq7v/v5mvva+YrM7fcdWySjNfAZwr8eLhRln
	 EkbPWV+anhEA2E7xjbyywg/PpkfRi3wacHlH288uNB6WXPFk+rUKOlUscrQR915+7m618
	 bIWPBWUlBSrM7/+9UK/Zxl+40U/LXH62VS0tjw53jFIVhFkVmGe5IRuYzcHDaHFqPdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211003;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Lq8nl1W63+lLTJRCA8nsdbISOSA18q304OBixvHi2MQ=;
	b=kIYptxBu/ZeJcUEJZoT/1F6RtSIPqDeTTX4KlsG5TjMBKVixSCSAXgKWuNXY9XpctKed
	 KUEjyP/jEfrAgZw4mI9xxlEftJvndj4ewVVdEZKAbXft8Uv4WWbg4++lF22hjdLwmmaBH
	 DATJ1eJ6TALRaz3fvGYmzeNI7aGUh2qBX8Jw+2rvp9teczzkj45Ag5uFGQ+DUWaupCzkw
	 BZ0D3YisqVdvYB5LQyEuK4Y/t4TcQucVHNV8GTh1kXEsP7tnxV5SW5fY2D44GdAcdTDrh
	 OVzqjNnsGBynPwAox4FmZ9RD7FbGUvmaq6YQ4MYmHOjualQW1HOfJSoI0hxdv1mM9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnseeRcc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2C8606A31D;
	Mon, 14 Dec 2026 01:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnseeRcc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED21E1F00936;
	Mon, 14 Dec 2026 01:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211002;
	bh=Lq8nl1W63+lLTJRCA8nsdbISOSA18q304OBixvHi2MQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RnseeRccKMmAky+bFGyaz1u5VJOzClRc4xzaNCEJnPzs2cOQ8HG7R4e4WgfwQ5epC
	 2iElkJVTY2l46lNpfHH0DLZHNuYOSRktslbszDvpuTzU/GBzdyRFAGwL5XO4yKo9eH
	 on5d302kqfVVLUkQbmF9yU92ORx95ZgWBP3HUnT5U57uNsNzeaTWfUT3VdWwhgUVMl
	 b7lqAGHO0Mx6xhR/YVCcDgXo3L8fQEFt6X+VE6vivKosC0Cp+eL6bYyVi+v1yRqLmC
	 3B7EIin6V3BNqSk/ZR23q20YV6dTKf+3ClTKrZMHDLoYJ4HqEeu0DrLso68jURNBFq
	 54dikErNw/YKA==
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
Subject: Re: [PATCH v5 01/18] liveupdate: Remove the list of steps from
 luo_preserve_file()'s comment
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
In-Reply-To: <20261123233924.3970932-2-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-2-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099442.2127881.12489286903798784475.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=454; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=gt//gR4lzUHYV7PBUqP6IUdw6ngralHYzR+MVWCBplM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N0/93P4EPUwU6LQ/v298ML8kJL4RM77hl7J
 fBd/WeNnhuJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdAAKCRC7dyhM23N6
 3q9mD/0cJBt4uUmY46EMdNHI3zOrqlaGe+EnnyeXX6Rupp7n8pp83QPqLvR66CiwIzNWKrXCv9W
 T6Bi4F3S/4O97oWTgjEbnZ1lhPVtIrJCyXHJvcUb1rLeXbp/DmQvkKJF5pTALFEZEJ1JtUgTXWA
 ssAKH+98dvBd8F/aGpwnYT8kq7G8k0tab3GltlC4+KQP1jAb+kuDO6N/td7WeG9e7z29Q+QbMhg
 zBeK20pNxUvUOCGprUSP1EaJw0cyZIMnKqXsn6aeCtO04BX1tc3mQUJzr99w65WaaP7Zmwy2oum
 X78r9H9+fEpsKDikSFp/4SOOgAqpvcZ8jGRHs3K4hVRcMNtkTVQ4wAls3oUTQufu40q2k9ONUSi
 mWwcCwojT8AnDP2Jba7f7pF8pTqqwHMTdNuX/UK0fXcaEI0gbpLZuo2fN8XtTuvs9rEqhnV/lf1
 dHlHR4L8ENOtDWCKdPihQ7nHjqoim8qCk0cSKYWiQCN3NTBLe/fPIJIDFvbTO2W8srUAA8j1Hlt
 hBI6Q4hLUnCHEm8xCGbJuqGZhBZpITeu5/kHse9dt3aKLg/J84r8H4S8bJIf2NIITzlcpnP5jQh
 39HrcbNdqdd3YpkeWPXduW5P3jTWLNrBwjzsRFxS8we0qC3Lvp7rFSZUEcO308rzrF3cu02U1xf
 NyyFSYHZ5W3/9mg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 23 Nov 2026 23:39:06 +0000, David Matlack <dmatlack@google.com> wrote:
> Remove the numbered list of steps from the kernel-doc comment of
> luo_preserve_file(), along with the sentence that introduces it, which
> repeats the first sentence of the previous paragraph.
> 
> The list only restates what the code does, and goes stale whenever the
> code changes.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

