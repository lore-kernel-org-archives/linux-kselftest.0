Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888953;
	b=KfFcXzfpfaokE8j3HlVhY2T31Zupz3GXURKm7bqR048qHDQVZ5fb8so9KnM9AR3TNFAr
	 YoTae9aCZonddOIpn7PDhqajBeQiYx+Rpf5aQULfRzo4sUVCkC5vWfhphDoB8N1Y5yaGx
	 QlMq5PYhQsebedA2Z3keETKe8niD+c6R9SNu6bX1wOTIyshFwzePwLY7DEPvPsAivQ48a
	 8qyzhIqrKOtc/bj7IyK1wBkvDpmDTRD3VBM4NPcHed1NI9p0IA7+QXn/URdG0NpLNYXOM
	 jWYO9hwEuNOyCYz2RHiJlo3Xb5P8sTjtYnYbKtrQpTl8oAlTXtTNI26c2utEmcRg6UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888953;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hrVxxTQvPbZWTZfljjtdYGi/l7YYoYFxutc9rgW+GtE=;
	b=LezdMHwzl2UvS91j8uhQiRC3pcBdJ6pKc4OOzIPC0jiWT98N2GCulfXJECW/aAit/t6G
	 PECBmNEfkVAhrAaKSK1bMt1FQqtxpsPW/LL6EajdkFTSVuNEsFUH6JVLXdlbcUMOZjc2C
	 grMSuzWBETV7StjnEjH64TIhyH2A+GPNnpaF29nv6iY4NDmli1J5mcXZlRLfOcOmLibLQ
	 TVEBdVoHZ9ML2VVfMfN5j2U7mJ7M5uxe5eaS9Ygebs63D36uLAYs9dJ9T9nkZSCi34D4h
	 gObUyaDqcu1vT3cLXH6EcbXI9W5n8/hb142KrqQA1OQNx2nmXcjKUdpUOkjQ6oHsqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ndt6Kxxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3881C606A330;
	Mon, 21 Dec 2026 21:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ndt6Kxxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8CD1F000D9;
	Mon, 21 Dec 2026 21:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888952;
	bh=hrVxxTQvPbZWTZfljjtdYGi/l7YYoYFxutc9rgW+GtE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ndt6Kxxfk3mppxpzfFI18Vh96YBvETLDkqB66jJzDH6wnt0FY1sMaH3SWegXT8P1h
	 g4ZEwfNkvScR72yVgdwNZwevtMGfR3oHOiJ7NKmEflbLJMWEpGh9PTBsVDgYEAXvSR
	 /YVsdwiLcHyyIRTPnx/5MwiTQOhBJvW6O3NPbtqHXnBy/IC+0XMCNxrnbOj3LSW+kK
	 8MpGfW1PChtTNwLNxegJyYVO9FhAr9xY760j1b4208HYQV/AHXuGM7svax20T216Nt
	 yy+A9mwo78s4oRgyRm6/2KOm33Stt2yPKzaPaUbLg2SHvo4kV0LC0EbOtocPId9+X5
	 M4rWd6bTLJaYg==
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
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in
 sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894483.2551658.2804947506470647308.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9239; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=yZ9sFgkTmSgGOk6X4DGMHxmRIsPXZ560fclYdvEvgWU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZuzClH0g5ywSOoeqcURouuzD1hr1yerJxJPL
 I8xDPWcpNWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbswAKCRC7dyhM23N6
 3mniEAC4EcG8SN6H4hXDjfe9yjoa2LXjgow6xEKNxKHvUq4gBAr+jTYls12HnNaze+FKARODfDP
 xLhpxVGQ/O3GysnQAVvujkMFS9aAg2IoRsDxNoszaA1yO5lyEYhn37WvJosLcqgYrNLiOUKtE98
 ADFA65JuifkKF/9XYOb2DwcteWmtnxgcKmjsv7VcFoog91OSsS+HcFyxzf1HvB72YJVbr8S32GX
 J2/FX74N7IRmtvY4HgkOhigLiSuTe3KF5Z8HJfYUdWcldoBDi9rMx4slZSvAnKmp2udFuu+TJQW
 SzVnVrmCsOwMYcOsGHvLnaB3Dh58vDVHcBVjcmlbL4ncN5Sp20Lb1ZctMwkeL2AMzcuxEDEzvjb
 W3gdcuS09U/CfT1doneBO5ricGhSxs0iZyjfZz9X0dOLY7o8hs7Os46Rn/9N3FZiiMelSPMM7MZ
 lwG191m6YbwdTo4WjWHA4VjwHXiw6abJUX5afjcisvVHOIR7K2l0mCSGVqQ/STnTZWI0yX9hQOP
 44Pxp6FD3pVI+zlo4u+/vQaYcMxS6hVjzmXKoXa8Kmh+0mpx5r9HnaKAwXlaJOQnXgaEdSzFfYS
 pph9JDdEjR8Mx9gcGaN2RIma8oh07o6kzh6/REGnBFnE3MAHdZO/Jbot0VuGu5AbWNCeb+iksx7
 FJljtC5Xl2rrV1Q==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail, and it needs to stop
> if the new kernel can't give back state that a VMM or service handed
> over.
> 
> Today only the process that opens /dev/liveupdate learns whether the
> incoming sessions could be deserialised. Opening /dev/liveupdate to
> check would itself trigger deserialisation on the first open and can get
> in the way of the real restorer because the device is exclusive-open.
> The collector polls procfs and sysfs, so it needs a result it can read
> after the event.
> 
> Expose the incoming deserialisation state as
> /sys/kernel/liveupdate/incoming/state, so a collector can stop the
> rollout on state=failed.
> 
> LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
> its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
> an attribute group, so that the next patch can add directories below it.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 22 ++++++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  3 +-
>  kernel/liveupdate/luo_core.c                  |  2 +
>  kernel/liveupdate/luo_internal.h              | 24 +++++++
>  kernel/liveupdate/luo_session.c               |  3 +
>  kernel/liveupdate/luo_sysfs.c                 | 69 +++++++++++++++++++
>  7 files changed, 123 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
>  create mode 100644 kernel/liveupdate/luo_sysfs.c
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> new file mode 100644
> index 000000000000..928459c95d81
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -0,0 +1,22 @@
> +What:		/sys/kernel/liveupdate/incoming/
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:
> +		Incoming Live Update Orchestrator (LUO) state.
> +		Present when live update is enabled. Each attribute is read
> +		independently.
> +Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of incoming LUO sessions:
> +
> +		"none"          No sessions were handed over.
> +		"pending"       Deserialization has not finished. It
> +		                starts on the first open of /dev/liveupdate.
> +		"deserialized"  The sessions can be retrieved.
> +		"failed"        Deserialization failed. Opening
> +		                /dev/liveupdate returns -EIO.

I think you want to make this a list to avoid thehtmldocs indentation errors:

        Status of incoming LUO sessions:

        - "none": No sessions were handed over.
        - "pending": Deserialization has not finished. It starts on
          the first open of /dev/liveupdate.
        - "deserialized": The sessions can be retrieved.
        - "failed": Deserialization failed. Opening /dev/liveupdate
          returns -EIO.

Same in patch 5

> +Users:		system monitoring
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..875e1f32d5e7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
>  S:	Maintained
>  C:	irc://irc.oftc.net/liveupdate
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
> +F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
>  F:	Documentation/core-api/liveupdate.rst
>  F:	Documentation/mm/memfd_preservation.rst
>  F:	Documentation/userspace-api/liveupdate.rst
> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index b73e19587f7f..1db58ff72bfb 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -12,6 +12,7 @@ luo-y :=								\
>  		luo_core.o						\
>  		luo_file.o						\
>  		luo_flb.o						\
> -		luo_session.o
> +		luo_session.o						\
> +		luo_sysfs.o

CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS (and let's 
keep it this way). So, let's gate this with CONFIG_SYSFS

  luo-$(CONFIG_SYSFS) += luo_sysfs.o

matches kho_debugfs.o.

Same for kho_sysfs.o in patch 5.

>  
>  obj-$(CONFIG_LIVEUPDATE)		+= luo.o
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 34422b81beaf..3519ee3fa201 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -75,6 +75,8 @@ static struct {
>   */
>  DECLARE_RWSEM(luo_register_rwlock);
>  
> +struct luo_incoming_stats luo_incoming_stats;
> +
>  static int __init early_liveupdate_param(char *buf)
>  {
>  	return kstrtobool(buf, &luo_global.enabled);
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 6c034be2d390..964261c55975 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -77,6 +77,30 @@ struct luo_session {
>  
>  extern struct rw_semaphore luo_register_rwlock;
>  
> +/**
> + * enum luo_incoming_state - Deserialization state of incoming sessions
> + * @LUO_INCOMING_NONE: No incoming sessions.
> + * @LUO_INCOMING_PENDING: Deserialization has not finished.
> + * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
> + * @LUO_INCOMING_FAILED: Deserialization failed.
> + */
> +enum luo_incoming_state {
> +	LUO_INCOMING_NONE,
> +	LUO_INCOMING_PENDING,
> +	LUO_INCOMING_DESERIALIZED,
> +	LUO_INCOMING_FAILED,
> +};
> +
> +/**
> + * struct luo_incoming_stats - Incoming session state
> + * @state: Deserialization state.
> + */
> +struct luo_incoming_stats {
> +	enum luo_incoming_state state;
> +};
> +
> +extern struct luo_incoming_stats luo_incoming_stats;
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 6ea2d3d36f70..382177c1bc04 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
>  		return err;
>  
>  	sh->active = true;
> +	luo_incoming_stats.state = LUO_INCOMING_PENDING;
>  	return 0;
>  }
>  
> @@ -624,12 +625,14 @@ int luo_session_deserialize(void)
>  	}
>  
>  	kho_block_set_destroy(&sh->block_set);
> +	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_DESERIALIZED);
>  
>  	return 0;
>  
>  save_err:
>  	kho_block_set_destroy(&sh->block_set);
>  	saved_err = err;
> +	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_FAILED);
>  	return err;
>  }
>  
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> new file mode 100644
> index 000000000000..7774e46de79d
> --- /dev/null
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -0,0 +1,69 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/liveupdate.h>
> +#include <linux/sysfs.h>
> +#include "luo_internal.h"

Nit: please also include <linux/errno.h> for -ENOMEM instead of relying
on transitive includes.

> +
> +static const char * const luo_incoming_state_names[] = {
> +	[LUO_INCOMING_NONE]		= "none",
> +	[LUO_INCOMING_PENDING]		= "pending",
> +	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
> +	[LUO_INCOMING_FAILED]		= "failed",
> +};
> +
> +static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
> +			  char *buf)
> +{
> +	enum luo_incoming_state state = READ_ONCE(luo_incoming_stats.state);
> +
> +	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
> +}
> +static struct kobj_attribute state_attr = __ATTR_RO(state);
> +
> +static struct attribute *incoming_attrs[] = {
> +	&state_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_group = {
> +	.attrs	= incoming_attrs,
> +};
> +
> +static const struct attribute_group *incoming_groups[] = {
> +	&incoming_group,
> +	NULL
> +};
> +
> +static int __init luo_sysfs_init(void)
> +{
> +	struct kobject *luo_kobj, *incoming_kobj;
> +	int err;
> +
> +	if (!liveupdate_enabled())
> +		return 0;
> +
> +	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
> +	if (!luo_kobj)
> +		return -ENOMEM;
> +
> +	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
> +	if (!incoming_kobj) {
> +		err = -ENOMEM;
> +		goto err_put_luo;
> +	}
> +
> +	err = sysfs_create_groups(incoming_kobj, incoming_groups);
> +	if (err)
> +		goto err_put_incoming;
> +
> +	return 0;
> +
> +err_put_incoming:
> +	kobject_put(incoming_kobj);
> +err_put_luo:
> +	kobject_put(luo_kobj);
> +	return err;
> +}
> +late_initcall(luo_sysfs_init);

Let's call this directly from luo_late_startup() instead of relying on
the implicit ordering of late_initcalls for these functions. We do not
know which one is called first.

-- 
Pasha

