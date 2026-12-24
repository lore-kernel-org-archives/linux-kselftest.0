Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112768;
	b=2AOZpFlHD/TqLZ3L9V2d0f+TYvaNOlil0kYuofbpS6TS7eVbYpbbZDsyxwCQieKJClOU
	 4nI23DT02l9Ne6u2/B1zJ7MF9wQXOxqLr2IOSfk/on/DNtJXHjomJfZX2TEp+RUFD8e6o
	 jjqzk1HL78uORTGrOL84GSlx2U/6lRAszxbaV9ffnW2SjVRYfMqTs/4iP20BNIY4RmusF
	 uSgmGCw88xDSSs98dATtGY73j8pvqN8oNhgMvi2WpDd4tZdAbj7IhN8AvMWz90KoAkNEJ
	 j6V1eiYH/DH/bOhij1EpwyiInFhfusZuvpBG1xk43Ira2Ey4TUno+sH/UNWtVitXxLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112768;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=MJ5JxfJCYjAfxxj0i+jneRjcUKWDwwwdi28Q7kaffwI=;
	b=s/cMV6BGwFU5m371SnKzB5dZwp3xG3glekQ7zrIk2/EQno0ttwUkiDGnnVeR4teXu47I
	 pIQlvo9dy+XeGRZfDA1GuSX8K8buvcq9Jwn0Rxxt0w8NiE1hhQHFWYIhOuJiTm5TMsmds
	 mX2FzYs/jB/8gUzg84pHlmSAvLp0tWorPz9k4rpuGminBWyXVkXPrS+3T0z4mG1yJot/Q
	 Ny19VNNnSRTwq6OnfN6OuuEimFEZDRrxOiw6VRwYbiDA/C3CnjBvFAjwngcnhBoC4unRv
	 9ZW2aFFNDJzOoNuAAyBNHh+5MqmqL5006Rw12XYDEhfwfjlBkRPvuYkauecapmppy8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUDgtN1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6515606A31A;
	Thu, 24 Dec 2026 11:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUDgtN1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5242F1F000D9;
	Thu, 24 Dec 2026 11:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112768;
	bh=MJ5JxfJCYjAfxxj0i+jneRjcUKWDwwwdi28Q7kaffwI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IUDgtN1CZ0TmLzDnfu9t68hj69uS2Mm0KHW7SDLY/96SdUMpvO0S5otlTELHhC3+k
	 MU1BR602hfGHDiA0JWuQ95jcUYwmY41Pwy33ypaAp8RiFVhbRIaFSlawRe9d1gkhER
	 lSqprnOvLSpEsnJwayNKKg3wqz5uIvyq4NyAM3EzuY+C5HaDQblRpkRj9OOSf1+nHp
	 6OWX72UXTaZKjBWvm2jB5LKggSwikPeQRZ0ongIpNWXgKlBZwrsamsjuXLUzsdj53A
	 MUFv7mFxmw0VF6f3qGmzOFmZ8kBMUQRgAhJnoQ7BGc4R2pgN4nfkGNGgQPtE/faiF8
	 0YlpDX2NRcWMg==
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
Subject: Re: [PATCH v5 02/18] liveupdate: Pass user argument to file
 preserve and retrieve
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
In-Reply-To: <20261123233924.3970932-3-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-3-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.2266192447971508274.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi David,

> Allow userspace to pass a file-handler-specific argument structure when
> preserving or retrieving an FD via LUO. File handlers may need
> additional context during preservation or retrieval, such as the file to
> restore into on retrieve, or other handler-specific parameters, without
> introducing separate ioctls for each file type. Whether the argument is
> required, optional, or unused is defined by the file handler.
> 
> Extend struct liveupdate_session_preserve_fd and
> struct liveupdate_session_retrieve_fd with a 64-bit arg field pointing
> to a handler-defined argument structure that begins with a 32-bit size
> field. Because IOCTL_OP validates a minimum size up to the token field,
> existing callers passing the 16-byte struct remain compatible and have
> arg zero-filled by copy_struct_from_user().
> 
> Add parg and rarg (struct liveupdate_arg_spec) to
> struct liveupdate_file_ops, initialized via LIVEUPDATE_ARG(_struct,
> _min_last), which records the full struct size and minimum required size
> while enforcing at compile time that handler argument structures begin
> with a 32-bit size field. When arg is non-zero, LUO validates the
> minimum size and copies the user argument via copy_struct_from_user() up
> to the handler's expected size and passes the kernel copy in
> struct liveupdate_file_op_args, or returns -EOPNOTSUPP if the handler
> does not accept an argument.
> 
> The argument only applies to the retrieve that restores the file.
> Retrieving a token that was already retrieved returns the existing file,
> so fail with -EBUSY if a non-zero argument is passed then, instead of
> silently ignoring it.
> 
> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> ---
>  include/linux/liveupdate.h       | 44 +++++++++++++++++++
>  include/uapi/linux/liveupdate.h  | 14 +++++++
>  kernel/liveupdate/luo_file.c     | 72 ++++++++++++++++++++++++++++++--
>  kernel/liveupdate/luo_internal.h |  5 ++-
>  kernel/liveupdate/luo_session.c  |  6 ++-
>  5 files changed, 133 insertions(+), 8 deletions(-)
>
> diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
> index 6051abc0612ce..7543f5d648d3d 100644
> --- a/include/linux/liveupdate.h
> +++ b/include/linux/liveupdate.h
> @@ -22,6 +22,36 @@ struct liveupdate_flb;
>  struct liveupdate_session;
>  struct file;
>  
> +/**
> + * struct liveupdate_arg_spec - Specification of a file handler user argument.
> + * @size:     Full size of the argument structure in the current kernel.
> + * @min_size: Minimum valid user-supplied size (offsetofend of the last
> + *            required field).
> + */
> +struct liveupdate_arg_spec {
> +	size_t size;
> +	size_t min_size;
> +};
> +
> +/**
> + * LIVEUPDATE_ARG - Validated specification of a file handler argument struct.
> + * @_struct:   The argument structure type.
> + * @_min_last: The last required member in @_struct.
> + *
> + * All file handler argument structures passed via
> + * &liveupdate_session_preserve_fd.arg or &liveupdate_session_retrieve_fd.arg
> + * must begin with a 32-bit @size field so they can be extended compatibly.
> + * Use this macro to initialize &liveupdate_file_ops.parg and
> + * &liveupdate_file_ops.rarg.
> + */
> +#define LIVEUPDATE_ARG(_struct, _min_last)				\
> +	{								\
> +		.size = sizeof(_struct) +				\
> +			BUILD_BUG_ON_ZERO(offsetof(_struct, size) != 0) + \
> +			BUILD_BUG_ON_ZERO(sizeof_field(_struct, size) != sizeof(u32)), \

Nit: maybe we should just declare liveupdate_arg_spec fields as u32?

-- 
Sincerely yours,
Mike.

