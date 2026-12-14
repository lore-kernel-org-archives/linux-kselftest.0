Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211016;
	b=LYE7a+K4JaZvJybCxk59tqTR2yt9A2NVRXYQarx+5/fQYbmyrvTyNR6jg5p1jzwWzKSj
	 26Q7ons/1TUKY2WnGnDx8u8QQkFzkhzjwkJ+yBkzJoXaGhYWuKHUcEr12Bml83NtkgNIr
	 zwkmnJY1aPQUjr8QjOFltdsf8RQpl+uHxqWTItguo49Lr215WdV6g3VrIVl/XFuXvPN54
	 wleDcQsZ8qmuamaNZl20XTAEZaiGD5nfR6K+GanXc3K5vN+o/6IxAjuCnILDpGMi/82oh
	 BWxRAfPHUMgNYMh1Ts9Rr3s2vLSds2YUqtIhiWBXdPEZUDzUVyUNuBDPbZryFH5uDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211016;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wqSs/JLysSJsPX58SPOV5cCqFrjBiprva/V4NjFvLbg=;
	b=t8xoTZSfBEWAlhmzGdtuveqJiAn38cEIjVWh1vlrnL+tlP8DU73MhRF1Z/gR5RkV8iKn
	 8zPrLAuXnmWHgl6NP3cWZ+fl4/oroevWtJOeBBFCqEP0ADgDEk9wl3W8hqNYQ+NolGJH5
	 VhXX6HdQQ2upyIvTvBY4oh9a//N5IjkuLJ5PyWpDL98XIAn0eM7orhNPFMBKJmTGtN7Si
	 qmha5kWEs7HQv5ELfJgZOI50hPl0bDAe/HmRkmMEzBBbHkCmAyx9y4DvuS9LiERWHZ9aU
	 eJNV3EE+7sgW6DBGFVBJzEzPjRXgftoDgKLF2D4w/wA1Q9OqaBWdRMk/0GUNBWzlveQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRTQ4jUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B1B606A330;
	Mon, 14 Dec 2026 01:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRTQ4jUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B3D1F01567;
	Mon, 14 Dec 2026 01:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211015;
	bh=wqSs/JLysSJsPX58SPOV5cCqFrjBiprva/V4NjFvLbg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KRTQ4jUMi/hLWhIJRmf6jLyGKUScV/pFUAacIWtSyUM3gW3yqAQmH2J2jMpIJnRCq
	 US+vgI86+WpH2A2UolYy2pU5xz3WnLkoF+qNQl6yAbvYkiD0WViDk2r/Uc3pzJ2gTd
	 WZQ/MetDwubHzNcUmLwMywE9Gfa8MDiy2ppIusJ6Wp2KwLIdPD/vwAk3KeT6k6YoXE
	 gbkVvrLCmXBW0RGQHq4mnsMURSYouSyXaqSwzdZpu9Sahxfj6yPbPwkkmGynhNtoIP
	 BuztAuP/42/DSMBY7BltWO3tOEYglS8BU9r9gQsVQGwDz6v0zx1kqMStaEJGNwwDL5
	 RZUQI11fJxWWw==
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
Subject: Re: [PATCH v5 17/18] selftests/liveupdate: Test retrieving tmpfs
 files preserved read-only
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
In-Reply-To: <20261123233924.3970932-18-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-18-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099447.2127881.794140607603278361.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=645; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=E4KsfFVIC3QsnhssDe1yNuNnfP9C4TLBRajU/vWF+Gc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N3tZLX0MNT3Rr+/r9vIJCxwGJO7H5WsolUU
 W5uG0bVUKWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdwAKCRC7dyhM23N6
 3gJeD/9x1lCfU7AS72zpqCqKqqTnVcAtVyaNA1pjZ+kCNlccB3ZKh8etgkii1HLfVSE+ninuCkC
 UPtjeR1sNwMBwSBJ4HXzy3D0Xvpkqc2LqfVjocyjNVIFpOKQWD/vSQczODYWQjlnTKVS076/jij
 YJuZp8U8mBzGluXxzixN7FXnpfAVI5kHIWNZZh0gmV/AbFonTCYg8m10nzct8G47bACItGpGlMu
 86iua7xxbNHjTqJxZsP0Bjx9wKCUTvZpDizjeC977eXpPRBMor80edm3HlhEc0LhqzS1ZuLiX4M
 xXoi4sYyoDxz19ND7ZaB942UAYOC49kxgy7nzD7IlflADj0ANzngPtWurWVX0t9bzob2PoLBgcH
 FC/kaN9YJwgELkvEbTIvLHVojpK8pruDREiZ1rL0KpQn3VgLS5Fid1Z1cNPKPX7benfFQnVZelh
 zMC6RUc5Hespl00DfrA0K75YGkxn38FcjyiZXccMQ/8mCYL0lAJEzw7id3tZhm7jmVAtD7s55dy
 WrKMDosqst8yg6c73DWmw0lSYzEuaYk8nhcC+t/YSHpMRZZBeGZjYt4ZYKR5JmvNtSeTKMQK6Fv
 gedueHTH5IVSnnmFfDAmg8p9zWm3ZFjV3OBDJezSFpiMlEEIuw/E8Tykn0UYn5jf/9YI3hWUlm4
 fozgZye5fZjCZiw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 23 Nov 2026 23:39:22 +0000, David Matlack <dmatlack@google.com> wrote:
> Add test cases to luo_tmpfs for source files preserved through a
> read-only fd, through a read-only mount, on a read-only superblock, and
> immutable files. Each of these cases except the first also preserves a
> sparse file, whose holes are filled when it is preserved. Check that
> the files are retrieved with their contents. Also check that the size of
> a preserved file is frozen, even when the file is opened by its path,
> and that writes within the file are preserved.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

