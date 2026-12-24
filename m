Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112779;
	b=C96tUmgy8iCNa3bRy2z/H8Op03c+ghRc05QEJtZyuzFHYCaXjTmo4WT7mkYWPCaUTFx5
	 GS/b7IkMmOA34MZYdaFE3/CoBPGbY7QI2npk8/eX524wPp88FMj6ZpYnuZXJctshVLUhW
	 xQCJTpXCcEFrPt/DYXJS42Bk3i/4dh+7rqw2BK4xce2Xr3k/cUo1888HzZuB1C/jnDzHN
	 txqIK6ywdPE73344IoRLm3Du02olY348KDwp8ri/4QSez2cIUtnNr2+s9cbEEbSleooaB
	 cE/1aqRhqtTHvyXlqu6/h7Xdn1hrwj0MNE9No0NO4cBCOhWDlzi46CfpW88UyIHrxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112779;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=w5dnOwhVVi6fSAQSEzuNEXn2QHI2gxrIW54gsSx886I=;
	b=A3cItlWox48xPsG/+GJ648Eu/4lz06kCu+sHmJclxoxihQ0wPNdD1y9bcHTkljpk6FGh
	 6vvPw/BjlOAX/lV18lzwOG8MOQ1nc8mYWhsPqgvJndkaqwQ0pzO3qBYeGa5Cwc+lhdqGf
	 UlZlE/FfbjxMgCbslFozKiROU/cYhLYRi8DFNWhE0ps49X3XjEp/2hIXjrvpkMPd/1dwC
	 N+V41JO2fU0C6Rm+WR8ImYouxCyn+s1j0xS45S2+mfZEMocHqarzfSALoC78pEIIgfgfa
	 leFwsYJ6K13cJqFMAfO6SS5N4rHMhaRgutfPLDjZPkp7gSdaPHjtnP3XWX1QM0tkxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd81KyQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C7E606A324;
	Thu, 24 Dec 2026 11:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd81KyQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E5B1F000DB;
	Thu, 24 Dec 2026 11:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112779;
	bh=w5dnOwhVVi6fSAQSEzuNEXn2QHI2gxrIW54gsSx886I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Zd81KyQoHp+/2mAV3T0lvIaF56uMYDl5pe9z+rr9n8l78ixQZCJv9SG1iNNARswbp
	 jyfbxQaq5wia/gdFxMoHjmSVohJGirdVua4ZKBv8pYeR/kfegn6dR7XehWfC6c00f0
	 w/Aqgziyr/BeF2nPBXZ98FqXYa13lNwu6HJaxLySM+pIgrXuuUe9zkZaQ/kZ466Em6
	 2p19wYCTsY4Bm+WlTbczn5gBpqpGNXaqymZR2XkVqAAgvaJuCB8YiTP9y9rkW71Yzn
	 P9AfTOMi28JzdBfbwXmuEnsC4Tx8KLuKaaeC1FPinTkhumjRWALyAAGfauJGj4Cb18
	 bWdU3NKcavlsw==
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
Subject: Re: [PATCH v5 06/18] liveupdate: Don't WARN if tracking a
 retrieved file fails
From: Mike Rapoport <rppt@kernel.org>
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
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-7-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-7-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.7765342552140987311.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi David,

> Handle a failure to add a retrieved file to luo_preserved_files instead
> of triggering a WARN_ON(). Make the failure permanent, and keep the file
> until the file set is finished, like any other retrieved file. Only warn
> if the file is already tracked (-EBUSY), which would be a kernel bug,
> since a retrieved file is always a new file.
> 
> xa_insert() can fail with -ENOMEM, and userspace can trigger that with
> LIVEUPDATE_SESSION_RETRIEVE_FD, so warning about it lets userspace crash
> systems with panic_on_warn.
> 
> The handler has already consumed the preserved state when this happens,
> so the retrieve can't be retried. Keeping the file ensures that its
> resources are not released before the file set is finished. When
> finishing the file set, only erase successfully retrieved files from
> luo_preserved_files, so that the id of a file that was never added
> doesn't erase the entry of another file.
> 
> Fixes: 00d0b372374f ("liveupdate: prevent double management of files")

I think it makes sense to merge it earlier as a fix. What do you say?

-- 
Sincerely yours,
Mike.

